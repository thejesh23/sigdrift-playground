Scenario 5: a name chosen on purpose, silenced where it's written
==================================================================

``percent`` is documented as ``pct`` on purpose (say, to match an old API).
The comment above the directive silences just that parameter; Sphinx doesn't
render comments.

.. module:: shop

.. sigdrift: ignore pct
.. function:: apply_discount(price, pct)
