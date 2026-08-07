------------------------------------------------------------
--  NyxOS-Ada - a freestanding kernel in Ada.
------------------------------------------------------------
--  Entered from boot.asm (32-bit protected mode). Compiled with no run-time
--  and every check suppressed (-gnatp), so it needs no GNAT runtime. The VGA
--  text buffer is an imported array overlaid at 0xB8000; Kmain paints the
--  banner and returns to the assembly stub, which halts.

with Interfaces;              use Interfaces;
with System.Storage_Elements; use System.Storage_Elements;

procedure Kmain is
   VGA : array (0 .. 80 * 25 - 1) of Unsigned_16
     with Import, Volatile, Address => To_Address (16#000B_8000#);

   Purple : constant Unsigned_16 := 16#0D00#;  --  bright magenta on black
   Blank  : constant Unsigned_16 := 16#0F20#;  --  white space
   Msg    : constant String := "NyxOS-Ada  ::  booting from scratch in Ada";
begin
   for I in VGA'Range loop
      VGA (I) := Blank;
   end loop;

   for I in Msg'Range loop
      VGA (I - Msg'First) :=
        Purple or Unsigned_16 (Character'Pos (Msg (I)));
   end loop;
end Kmain;
