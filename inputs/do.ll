; has do-while loop, should exit with code 1

define dso_local signext range(i32 -2147483647, -2147483648) i32 @f(i32 noundef signext %a) local_unnamed_addr #0 {
entry:
  %b = alloca i32, align 4
  call void @llvm.lifetime.start.p0(ptr nonnull %b)
  store volatile i32 2, ptr %b, align 4
  br label %do.body

do.body:                                          ; preds = %do.body, %entry
  %a.addr.0 = phi i32 [ %a, %entry ], [ %inc, %do.body ]
  %inc = add nsw i32 %a.addr.0, 1
  %b.0.b.0.b.0.b.0. = load volatile i32, ptr %b, align 4
  %dec = add nsw i32 %b.0.b.0.b.0.b.0., -1
  store volatile i32 %dec, ptr %b, align 4
  %tobool.not = icmp eq i32 %b.0.b.0.b.0.b.0., 0
  br i1 %tobool.not, label %do.end, label %do.body

do.end:                                           ; preds = %do.body
  call void @llvm.lifetime.end.p0(ptr nonnull %b)
  ret i32 %inc
}
