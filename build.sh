#!/usr/bin/env bash
set -e

# ---- Config ----
CLANG_DIR="$HOME/clang"                      # neyanninte clang-21 folder
KERNEL_DIR="$(pwd)"                          # ee script kernel source root il ninnu run cheyyuka
DEFCONFIG="Nethunter_defconfig"              # vendi config name (case sensitive, veruthe cheyyuka if different)
OUT_DIR="out"

# ---- Toolchain PATH ----
export PATH="$CLANG_DIR/bin:$PATH"
export ARCH=arm64
export LLVM=1
export LLVM_IAS=1
export CROSS_COMPILE=aarch64-linux-gnu-
export CROSS_COMPILE_ARM32=arm-linux-gnueabi-

echo "[*] clang version:"
clang --version | head -n 1

cd "$KERNEL_DIR"

# ---- Step 1: .config ill enkil mathram defconfig run cheyyuka ----
if [ ! -f "$OUT_DIR/.config" ]; then
    echo "[*] $OUT_DIR/.config illa -> $DEFCONFIG upayogichu create cheyyunnu"
    make O="$OUT_DIR" ARCH=arm64 LLVM=1 LLVM_IAS=1 "$DEFCONFIG"
else
    echo "[*] $OUT_DIR/.config already undu -> defconfig step skip cheyyunnu"
fi

# ---- Step 2: Build ----
echo "[*] Kernel build thudangunnu..."
make -j"$(nproc)" O="$OUT_DIR" \
    ARCH=arm64 \
    LLVM=1 \
    LLVM_IAS=1 \
    CROSS_COMPILE=aarch64-linux-gnu- \
    CROSS_COMPILE_ARM32=arm-linux-gnueabi-

echo "[*] Build finish. Output: $OUT_DIR/arch/arm64/boot/ il nokku."
