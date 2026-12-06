Scenario 10: adopting sigdrift on docs that already have findings
==================================================================

These docs have two old mistakes. Record them in a baseline, and only new
drift fails from then on.

.. module:: shop

.. function:: total(items, *, tax_rate=0.0)

.. function:: apply_discount(price, pct)
