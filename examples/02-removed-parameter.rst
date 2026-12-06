Scenario 2: the docs list a parameter the code doesn't have (SD003)
====================================================================

``currency`` was never a parameter of ``total`` (it belongs to ``Cart``).

.. module:: shop

.. function:: total(prices, *, tax_rate=0.0, currency="USD")
