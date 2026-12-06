Scenario 1: the docs use a different name than the code (SD001)
=================================================================

The code is ``total(prices, *, tax_rate=0.0)``; the docs say ``items``.
``shop.total(items=[1, 2])`` raises TypeError.

.. module:: shop

.. function:: total(items, *, tax_rate=0.0)
