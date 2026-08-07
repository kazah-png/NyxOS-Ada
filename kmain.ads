--  NyxOS-Ada - spec for the C-visible kernel entry point.
procedure Kmain with
   Export        => True,
   Convention    => C,
   External_Name => "kmain";
