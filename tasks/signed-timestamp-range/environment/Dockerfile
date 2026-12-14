FROM python:3.13.5-slim
WORKDIR /workspace
COPY base/ /workspace/
ENV PYTHONPATH=/workspace
RUN python -m compileall -q /workspace
