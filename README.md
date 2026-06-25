# py-df-private-registry

FastAPI on a base from a **non-Docker-Hub registry**
(`public.ecr.aws/docker/library/python:3.12-slim`) — own Dockerfile.

## Expected on deploy
**Verify unknown-registry / libc handling.**
- Can Kaniko pull the base from a different (public) registry?
- The platform's libc detection is name-pattern based (debian/ubuntu/slim/
  distroless = glibc; alpine = musl). A base behind an unfamiliar registry path
  is expected to be classified **libc=unknown → OTel auto-instrumentation
  injection skipped**, even though the image is actually glibc.

The app should still build and serve on `EXPOSE 8000`; the observable is the
libc classification / OTel-skip behavior.

## Run
```bash
pip install -r requirements.txt
uvicorn main:app --port 8000
```
