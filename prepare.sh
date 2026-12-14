#!/bin/bash
set -euo pipefail
umask 077
here="$(cd "$(dirname "$0")" && pwd)"
revision=4334a025cfdfcbf10ed5d98d5f07914797e7c19f
target="$HOME/AutoNext-iOS-$revision"
if [[ "$(uname -s)" != Darwin ]]; then
    echo '需要 Mac 和 Xcode 27.1。'
    exit 2
fi
xcodebuild -version | grep -qx 'Xcode 27.1' || { echo '请先选择 Xcode 27.1。'; exit 2; }
if [[ ! -e "$target" ]]; then
    mkdir "$target"
    git -C "$target" init -q
    git -C "$target" remote add origin https://github.com/TelegramMessenger/Telegram-iOS.git
    git -C "$target" fetch --depth=1 origin "$revision"
    git -C "$target" checkout --detach FETCH_HEAD
fi
cd "$target"
[[ "$(git rev-parse HEAD)" == "$revision" ]] || { echo '源码版本不匹配，已停止。'; exit 2; }
if git apply --reverse --check "$here/AutoNext.patch" 2>/dev/null; then
    echo '补丁已应用。'
else
    git apply --check "$here/AutoNext.patch"
    git apply "$here/AutoNext.patch"
fi
src=submodules/GalleryUI/Sources
for file in "$src"/Gallery{Controller,ControllerNode,PagerNode}.swift "$src"/Items/UniversalVideoGalleryItem.swift; do
    xcrun swiftc -frontend -parse "$file"
done
scratch="$(mktemp -d)"
trap 'rm -f "$scratch/Check.swift"; rmdir "$scratch"' EXIT
{
    echo 'import Foundation'
    sed -n '/^\/\/ AutoNextPolicy begin/,/^\/\/ AutoNextPolicy end/p' "$src/GalleryPagerNode.swift"
    cat "$here/Tests.swift"
} > "$scratch/Check.swift"
xcrun swift "$scratch/Check.swift"
if [[ "$#" -eq 0 ]]; then
    echo '语法与切换规则检查已通过。请按说明配置签名后再次运行。'
    exit 0
fi
[[ "$1" == "--project" ]] || exit 2
config="$HOME/.autonext-ios-development.json"
if [[ ! -f "$config" ]]; then
    cp build-system/template_minimal_development_configuration.json "$config"
    chmod 600 "$config"
    echo "请编辑 $config 并重新执行 --project"
    exit 0
fi
python3 - "$config" <<'PY'
import json,sys
c=json.load(open(sys.argv[1]))
for k in ['api_id','api_hash','bundle_id','team_id']:
    if not c.get(k) or '{!' in str(c[k]):
        raise SystemExit('请填写 '+k)
if not str(c['api_id']).isdigit() or len(str(c['api_hash']))!=32:
    raise SystemExit('请检查本机 API 配置。')
PY
git submodule update --init --recursive --jobs 6
python3 build-system/Make/Make.py --cacheDir="$HOME/telegram-bazel-cache" generateProject \
  --configurationPath="$config" --xcodeManagedCodesigning
echo "请在 Xcode 中检查签名并构建，源码目录 $target"

