Scenario 8: things that look wrong but aren't (no findings)
============================================================

- ``log`` takes ``*args`` and ``**kwargs``, so documented positional names and
  any keyword are fine.
- ``[qty]`` uses the old "optional argument" bracket notation, which describes
  a position, so it's skipped by default. ``--include-brackets`` checks it
  too, and then the wrong name (the code says ``quantity``) is reported.
- ``GiftCart(Cart)`` lists a base class, not a constructor argument.
- A leading ``self`` is ignored.

.. module:: shop

.. function:: log(message, first, second, *, any_keyword=None)

.. class:: GiftCart(Cart)

   .. method:: add(self, item[, qty])
