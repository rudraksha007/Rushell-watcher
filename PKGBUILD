# Maintainer: rudraksha007
pkgname=rushell-watcher
pkgver=0.1.0
pkgrel=1
pkgdesc="Screen time tracker daemon and analytics dashboard for Rushell"
arch=('any')
url="https://github.com/rudraksha007/Rushell-watcher"
license=('LicenseRef-custom')
depends=(
    'rushell'
    'python'
    'hyprland'
)
source=()

package() {
    local comp_dir="$pkgdir/usr/share/rushell/watcher"
    install -dm755 "$comp_dir"

    while IFS= read -r -d '' file; do
        local rel="${file#$startdir/}"
        local mode=644
        if [[ "$file" == *.py || -x "$file" ]]; then
            mode=755
        fi
        install -Dm"$mode" "$file" "$comp_dir/$rel"
    done < <(
        find "$startdir" -maxdepth 1 -type f \
            ! -name 'PKGBUILD' \
            ! -name '.gitignore' \
            ! -name '*.pyc' \
            ! -name 'test_*.py' \
            ! -name 'temp_*' \
            ! -name '*.pkg.tar*' \
            -print0
    )
}
