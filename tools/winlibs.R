if(!file.exists("../.deps/libssl/include/openssl/pem.h")){
  unlink("../.deps", recursive = TRUE)
  url <- if(grepl("aarch", R.version$platform)){
    "https://github.com/r-windows/bundles/releases/download/openssl-3.5.8/openssl-3.5.8-clang-aarch64.tar.xz"
  } else if(grepl("clang", Sys.getenv('R_COMPILED_BY'))){
    "https://github.com/r-windows/bundles/releases/download/openssl-3.5.8/openssl-3.5.8-clang-x86_64.tar.xz"
  } else {
    "https://github.com/r-windows/bundles/releases/download/openssl-3.5.8/openssl-3.5.8-ucrt-x86_64.tar.xz"
  }
  download.file(url, basename(url), quiet = TRUE)
  dir.create("../.deps", showWarnings = FALSE)
  untar(basename(url), exdir = "../.deps", tar = 'internal')
  unlink(basename(url))
  setwd("../.deps")
  file.rename(list.files(), 'libssl')
}
