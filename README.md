# FigCraft Converter

Convert Figma `.fig` files into `.figcraft` files using `figcraft-cli` in Docker.
It converts all `.fig` files inside `input/` to `.figcraft` files and saves them in `output/`.

## Requirements

- Docker
- Docker Compose

The container supports Linux x64 (`amd64`) and ARM64 (`arm64`). Docker selects
the host's native architecture, and the build downloads the matching FigCraft
release archive (`x86_64` for x64 or `aarch64` for ARM64).

## Usage

Place your `.fig` files in `input/`, then run this command from the project
directory:

```sh
docker compose run --build --rm converter
```

This builds the image, runs the converter once, and automatically removes the
container when it exits. Converted files remain in the local `output/` directory.
The built image remains available for later runs.

To select a FigCraft version, pass the `FIGCRAFT_VERSION` build argument without
the leading `v` (it defaults to `0.16.0` when omitted):

```sh
docker compose build --build-arg FIGCRAFT_VERSION=0.16.0 converter
docker compose run --rm converter
```

For example:

```text
input/example.fig -> output/example.figcraft
```
