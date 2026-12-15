#!/bin/bash
set -e

echo "========== Installing TimeControl v3.2.1 =========="

# 必须在 OpenWrt 源码根目录执行
mkdir -p package/custom

# 清理旧版本
rm -rf package/custom/luci-app-timecontrol

# 下载指定版本
git clone --depth 1 --branch v3.2.1 \
    https://github.com/sirpdboy/luci-app-timecontrol.git \
    /tmp/luci-app-timecontrol

# 复制实际软件包目录
cp -a \
    /tmp/luci-app-timecontrol/luci-app-timecontrol \
    package/custom/luci-app-timecontrol

# 清理临时文件
rm -rf /tmp/luci-app-timecontrol

echo "========== TimeControl v3.2.1 Installed =========="
