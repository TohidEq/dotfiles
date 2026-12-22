function rotate-portrait-to-landscape-images
    mkdir backupimages321123
    for img in *.jpg *.jpeg *.png
        test -f "$img"; or continue
        if test (identify -format '%h' "$img") -gt (identify -format '%w' "$img")
            set -l name (path change-extension '' "$img")
            magick "$img" -rotate 90 -quality 100 "$name"_rotated(path extension "$img")
            echo "$img => _rotated"
            mv $img ./backupimages321123/$img
        end
    end
end
