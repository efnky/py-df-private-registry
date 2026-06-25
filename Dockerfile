# Base from a NON-Docker-Hub registry (AWS ECR Public mirror of python:3.12-slim).
# It is glibc and pullable, but the platform's libc detection keys on image-name
# patterns (debian/ubuntu/slim/distroless/alpine); a base behind an unfamiliar
# registry path is expected to be classified libc=unknown → OTel inject skipped.
FROM public.ecr.aws/docker/library/python:3.12-slim

WORKDIR /app

COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

EXPOSE 8000
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
