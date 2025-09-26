; has for loop, should exit with code 1

define dso_local float @f(float noundef %a, i32 noundef signext %b) local_unnamed_addr #0 {
entry:
  %tobool.not3 = icmp eq i32 %b, 0
  br i1 %tobool.not3, label %for.end, label %for.body

for.body:                                         ; preds = %entry, %for.body
  %b.addr.05 = phi i32 [ %dec, %for.body ], [ %b, %entry ]
  %a.addr.04 = phi float [ %mul, %for.body ], [ %a, %entry ]
  %dec = add nsw i32 %b.addr.05, -1
  %conv = sitofp i32 %b.addr.05 to float
  %mul = fmul float %a.addr.04, %conv
  %tobool.not = icmp eq i32 %dec, 0
  br i1 %tobool.not, label %for.end, label %for.body

for.end:                                          ; preds = %for.body, %entry
  %a.addr.0.lcssa = phi float [ %a, %entry ], [ %mul, %for.body ]
  ret float %a.addr.0.lcssa
}