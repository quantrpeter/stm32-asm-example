On iterations 5 → 1, the result is non-zero, so Z = 0 and b.ne jumps back to loop.
When x0 reaches 0, subs sets Z = 1, so b.ne does not branch and the loop exits.
Without s: writing sub x0, x0, #1 changes x0 but never updates Z, so b.ne reads stale flags and never stops on 0, and led will never blink