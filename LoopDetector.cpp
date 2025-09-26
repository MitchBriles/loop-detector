#include "llvm/IR/PassManager.h"
#include "llvm/IR/BasicBlock.h"
#include "llvm/Pass.h"
#include "llvm/ADT/Statistic.h"
#include "llvm/Passes/PassBuilder.h"
#include "llvm/Passes/PassPlugin.h"
#include "llvm/Transforms/Utils/BasicBlockUtils.h"
#include "llvm/IR/Function.h"
#include "llvm/IR/Instructions.h"
#include "llvm/IR/Verifier.h"
#include <llvm/Analysis/LoopInfo.h>

using namespace llvm;

// New PM pass
struct LoopDetector : public PassInfoMixin<LoopDetector> {
  // return 1 if a loop is detected, 0 otherwise
  static PreservedAnalyses run(Function& F, FunctionAnalysisManager& A) {
    LoopInfo& LI = A.getResult<LoopAnalysis>(F);
    exit(!LI.empty());

    return PreservedAnalyses::all();
  }

  static bool isRequired() { return true; }
};


// Register new PM
PassPluginLibraryInfo getLoopDetectorPluginInfo() {
  return {LLVM_PLUGIN_API_VERSION, "LoopDetector", LLVM_VERSION_STRING,
          [](PassBuilder& PB) {
            PB.registerPipelineParsingCallback(
                [](StringRef Name, FunctionPassManager &FPM,
                   ArrayRef<PassBuilder::PipelineElement>) {
                  if (Name == "loop-detector") {
                    FPM.addPass(LoopDetector());
                    return true;
                  }
                  return false;
                });
          }};
}

extern "C" LLVM_ATTRIBUTE_WEAK ::PassPluginLibraryInfo
llvmGetPassPluginInfo() {
  return getLoopDetectorPluginInfo();
}
