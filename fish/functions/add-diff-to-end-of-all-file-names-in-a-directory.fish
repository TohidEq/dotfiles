function add-diff-to-end-of-all-file-names-in-a-directory
     if test (count $argv) -ne 1
        echo "Usage: add-diff <directory> [ !! NO {'/', './', '~/'} ]" >&2
        return 1
    end
    
    set -l dir (string replace -r '/+$' '' -- $argv[1])
    
    if test -z "$dir"; or test "$dir" = "/" ; or test "$dir" = "." ; or test "$dir" = "~"
        echo "Error: Unsafe directory path: $argv[1]" >&2
        return 1
    end
    
    if not test -d "$dir"
        echo "Error: Directory does not exist: $dir" >&2
        return 1
    end
    
    for f in "$dir"/*
        if test -f "$f"
            if string match -q '*.diff' -- "$f"
                continue
            end
            
            mv -- "$f" "$f.diff"
        end
    end
end
