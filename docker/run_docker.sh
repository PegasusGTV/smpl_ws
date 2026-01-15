#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="${IMAGE_NAME:-ros1-moveit-gazebo:noetic-20.04}"
CONTAINER_NAME="${CONTAINER_NAME:-$(basename "$PWD")-ros1-sim}"
ROS_USER="${ROS_USER:-ros}"
HOST_PROJECT_DIR="${HOST_PROJECT_DIR:-$PWD}"
EXTRA_RUN_ARGS=${EXTRA_RUN_ARGS:-}

BUILD_UID="${BUILD_UID:-$(id -u)}"
BUILD_GID="${BUILD_GID:-$(id -g)}"

SCRIPT_DIR="$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &>/dev/null && pwd )"

usage() {
  cat <<EOF
Usage: $0 [build|run|bash] [-- <extra docker run args>]
Set NO_GPU=1 to force CPU mode.
EOF
}

do_build() {
  docker build \
    --build-arg UID="$BUILD_UID" \
    --build-arg GID="$BUILD_GID" \
    --build-arg USERNAME="$ROS_USER" \
    -t "$IMAGE_NAME" "$SCRIPT_DIR"
}

gpu_args=()
detect_gpu() {
  if [[ -z "${NO_GPU:-}" ]]; then
    if command -v nvidia-smi >/dev/null 2>&1 && docker info 2>/dev/null | grep -qi 'Runtimes:.*nvidia'; then
      gpu_args+=(--gpus all)
    fi
  fi
}

x_access() {
  if [[ -n "${DISPLAY:-}" && -d /tmp/.X11-unix ]]; then
    command -v xhost >/dev/null 2>&1 && xhost +local:root >/dev/null 2>&1 || true
  fi
}

common_run() {
  detect_gpu
  x_access

  run=(docker run -it --rm
       --name "$CONTAINER_NAME"
       "${gpu_args[@]}"
       --env DISPLAY="${DISPLAY:-}"
       --env QT_X11_NO_MITSHM=1
       -v /tmp/.X11-unix:/tmp/.X11-unix:rw
       -v "$HOST_PROJECT_DIR:/home/$ROS_USER/project:rw"
       -v /dev/dri:/dev/dri
       --network host
       --ipc host
       --privileged)

  # pass any extra args before the IMAGE
  if [[ -n "$EXTRA_RUN_ARGS" ]]; then
    # shellcheck disable=SC2206
    run+=($EXTRA_RUN_ARGS)
  fi
  if [[ "$#" -gt 0 && "$1" == "--" ]]; then
    shift
    run+=("$@")
    set --
  fi

  # IMAGE MUST COME BEFORE THE COMMAND:
  run+=("$IMAGE_NAME")

  # command after image (default: bash)
  if [[ $# -gt 0 ]]; then
    run+=("$@")
  else
    run+=("bash")
  fi

  "${run[@]}"
}

case "${1:-run}" in
  build) do_build ;;
  run)   shift || true; do_build; common_run "$@" ;;
  bash)  shift || true; do_build; common_run bash "$@" ;;
  -h|--help|help) usage ;;
  *) echo "Unknown command: $1"; usage; exit 1 ;;
esac
