# RK3326

This is a SoC device for RK3326

**Build**

* `PROJECT=Rockchip DEVICE=RK3326 ARCH=aarch64 UBOOT_SYSTEM=odroidgo2 make image`
* `PROJECT=Rockchip DEVICE=RK3326 ARCH=aarch64 UBOOT_SYSTEM=odroidgo2v11 make image`
* `PROJECT=Rockchip DEVICE=RK3326 ARCH=aarch64 UBOOT_SYSTEM=odroidgo3 make image`
* `PROJECT=Rockchip DEVICE=RK3326 ARCH=aarch64 UBOOT_SYSTEM=rg351m make image`
* `PROJECT=Rockchip DEVICE=RK3326 ARCH=aarch64 UBOOT_SYSTEM=rg351mp make image`
* `PROJECT=Rockchip DEVICE=RK3326 ARCH=aarch64 UBOOT_SYSTEM=rg351v make image`

**ANBERNIC RG351MP with the V2 panel**

If the screen does not display correctly, open `boot.ini` on the first partition and move the `#`
from the `rk3326-anbernic-rg351mp-v2.dtb` line to the `rk3326-anbernic-rg351mp.dtb` line.
