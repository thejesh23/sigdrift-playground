Scenario 7: classes, nested methods, classmethods and staticmethods
====================================================================

The constructor is ``Cart(owner, *, currency="USD")`` and ``Cart.add`` is
``add(item, quantity=1)``. Two names below are wrong; the classmethod and
staticmethod are right.

.. module:: shop

.. class:: Cart(user, *, currency="USD")

   .. method:: add(product, quantity=1)

   .. classmethod:: from_items(owner, items)

   .. staticmethod:: validate_sku(sku)
