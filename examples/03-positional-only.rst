Scenario 3: positional-only parameter documented without "/" (SD002, opt-in)
=============================================================================

The code is ``round_price(amount, /, ndigits=2)``. The docs leave out ``/``,
so readers may try ``round_price(amount=1.234)``, which fails.
SD002 is off by default; turn it on with ``--select SD001,SD002,SD003``.

.. module:: shop

.. function:: round_price(amount, ndigits=2)
