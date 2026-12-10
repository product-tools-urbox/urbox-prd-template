#!/usr/bin/env bash
# prd-release.sh — tự phát hành PRD (bộ chung của team Product Design UrBox, từ R634).
# Chạy bởi .github/workflows/prd-release.yml mỗi khi nhánh main nhận commit.
# Mỗi thư mục cấp một là một tính năng. File PRD mang số version ở cuối tên: <ten>-v<version>.<đuôi>
#   ví dụ  ten-tinh-nang/PRD-ten-tinh-nang-v1.27.md  →  tag ten-tinh-nang-v1.27, Release "PRD ten-tinh-nang v1.27" kèm file.
# Version cao nhất của thư mục chưa có tag  → tạo Release.
# Version đó đã có tag mà nội dung file đổi  → báo lỗi: sửa nội dung thì phải tăng số version.
set -euo pipefail
shopt -s nullglob  # kho chưa có thư mục tính năng: vòng lặp không chạy, không báo lỗi (từ R660, lỗi thấy khi chạy thật 09/12/2026)

fail=0; made=0
server="${GITHUB_SERVER_URL:-https://github.com}"; repo="${GITHUB_REPOSITORY:-}"
lsf() { git -c core.quotepath=off ls-files -- "$1"; }
ver_of() { printf '%s\n' "$1" | sed -nE 's/.*-v([0-9]+(\.[0-9]+)*)\.[A-Za-z0-9]+$/\1/p'; }

for dir in */; do
  dir="${dir%/}"
  case "$dir" in .*|_*) continue ;; esac
  [ -n "$(lsf "$dir" | head -n 1)" ] || continue
  if ! printf '%s' "$dir" | grep -Eq '^[a-z0-9][a-z0-9-]*$'; then
    echo "::error::Thư mục \"$dir\": tên thư mục tính năng chỉ gồm chữ thường không dấu, số và gạch nối (ví dụ ten-tinh-nang)."; fail=1; continue
  fi

  best=""
  while IFS= read -r f; do
    v="$(ver_of "$f")"; [ -n "$v" ] || continue
    best="$(printf '%s\n%s\n' "$best" "$v" | sed '/^$/d' | sort -V | tail -n 1)"
  done < <(lsf "$dir")
  if [ -z "$best" ]; then
    echo "::warning::Thư mục \"$dir\" chưa có file nào mang số version ở cuối tên (ví dụ PRD-$dir-v1.0.md): chưa phát hành."; continue
  fi

  files=()
  while IFS= read -r f; do
    [ "$(ver_of "$f")" = "$best" ] && files+=("$f")
  done < <(lsf "$dir")

  tag="$dir-v$best"
  if git rev-parse -q --verify "refs/tags/$tag" >/dev/null; then
    if ! git diff --quiet "$tag" HEAD -- "${files[@]}"; then
      echo "::error::$tag đã phát hành nhưng nội dung file vừa đổi. Sửa nội dung thì tăng số version trong tên file (ví dụ v$best → v$best.1) rồi đẩy lại; bản đã phát hành giữ nguyên."
      fail=1
    else
      echo "$tag: đã phát hành, không đổi."
    fi
    continue
  fi

  prev="$(git tag --list "$dir-v*" | sort -V | tail -n 1)"
  body="$(git log -1 --format=%b | sed '/^[[:space:]]*$/d')"
  [ -n "$body" ] || body="$(git log -1 --format=%s)"
  {
    echo "PRD $dir · v$best"
    echo
    echo "Thay đổi so với bản trước (theo người đẩy):"
    echo
    echo "$body"
    echo
    if [ -n "$prev" ] && [ -n "$repo" ]; then echo "So sánh với $prev: $server/$repo/compare/$prev...$tag"; fi
    echo
    echo "Dòng để dán vào tài liệu trao đổi với Product Design:"
    echo
    if [ -n "$repo" ]; then echo "PRD áp dụng: $dir v$best · $server/$repo/releases/tag/$tag"; else echo "PRD áp dụng: $dir v$best"; fi
  } > "${RUNNER_TEMP:-/tmp}/prd-notes.md"

  gh release create "$tag" --target "${GITHUB_SHA:-HEAD}" --title "PRD $dir v$best" \
    --notes-file "${RUNNER_TEMP:-/tmp}/prd-notes.md" "${files[@]}"
  echo "$tag: đã tạo Release (${#files[@]} file)."
  made=$((made + 1))
done

echo "Số Release mới: $made"
exit "$fail"
