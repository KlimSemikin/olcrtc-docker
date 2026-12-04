FROM --platform=$BUILDPLATFORM golang:1.26.5-bookworm AS build
ARG TARGETOS
ARG TARGETARCH
WORKDIR /src
COPY . .
RUN CGO_ENABLED=0 GOOS="$TARGETOS" GOARCH="$TARGETARCH" \
    go build -mod=readonly -buildvcs=true -trimpath -ldflags='-s -w' \
    -o /out/olcrtc ./cmd/olcrtc

FROM gcr.io/distroless/static-debian12:nonroot
COPY --from=build /out/olcrtc /usr/local/bin/olcrtc
COPY --from=build /src/LICENSE /src/NOTICE /src/docs/upstream-license-wtfpl.txt /usr/share/licenses/olcrtc/
WORKDIR /etc/olcrtc
USER 65532:65532
ENTRYPOINT ["/usr/local/bin/olcrtc"]
CMD ["/etc/olcrtc/server.yaml"]
