# LoopDetector

A helper pass that, given valid LLVM IR, exits with 1 if the function has a loop, and 0 otherwise.

## Build
Make sure the `$LLVM_DIR` environment variable is set to your LLVM build directory (i.e. `~/llvm-project/build`).
```sh
cd LoopDetector
cmake -B build .
make -C build
```

## Run
Something like
```sh
$LLVM_DIR/bin/opt -load-pass-plugin build/libLoopDetector.so \
                  --passes="loop-detector"                   \
                  -disable-output                            \
                  inputs/for.ll
```
