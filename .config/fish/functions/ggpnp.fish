function ggpnp --description 'ggl then ggp'
    if test (count $argv) = 0
        ggl; and ggp
    else
        ggl "$argv"; and ggp "$argv"
    end
end
