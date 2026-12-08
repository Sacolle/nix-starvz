{ 
    lib,
    fetchFromGitHub,
    rPackages,
    # StarPU,
    arrow-cpp,
    pkg-config,
    R
}:
rPackages.buildRPackage {
    name = "starvz";

    src = fetchFromGitHub {
        owner = "schnorr";
        repo = "starvz";
        rev = "CRAN_0.7.1";
        hash = "sha256-zTwr08/0hFdzk/vsxQ2N0MRmEFDm2twYsmVBgXPxpow=";
    };
    patches = [
        # Read Size as double: int32 turns sizes >= 2^31 bytes into NA.
        ./starvz-size-double.patch
        # Read the Priority and NumaNodes worker-state columns StarPU 1.4 emits,
        # otherwise GFlop/X/Y/Iteration/Subiteration are shifted by one column.
        ./starvz-worker-columns.patch
    ];

    nativeBuildInputs = [ pkg-config R  rPackages.arrow];

    buildInputs = [ arrow-cpp 
    # StarPU 
    ];

    propagatedBuildInputs = with rPackages; [
        rPackages.arrow
        magrittr
        dplyr
        ggplot2
        tibble
        rlang
        tidyr
        patchwork
        purrr
        readr
        stringr
        yaml
        lpSolve
        gtools
        data_tree
        RColorBrewer
        zoo
        Rcpp
        BH
    ];

    doCheck = true;
}
