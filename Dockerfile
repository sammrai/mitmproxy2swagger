FROM python:3.12-slim
COPY . /pkg
RUN pip install --no-cache-dir /pkg
WORKDIR /work
ENTRYPOINT ["mitmproxy2swagger"]
