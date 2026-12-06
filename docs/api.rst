API reference
=============

.. module:: shop

.. function:: total(prices, *, tax_rate=0.0)

   Sum *prices* and add tax.

.. function:: apply_discount(price, percent)

   Take *percent* off *price*.

.. function:: round_price(amount, /, ndigits=2)

   Round a price.

.. class:: Cart(owner, *, currency="USD")

   A shopping cart.

   .. method:: add(item, quantity=1)

   .. classmethod:: from_items(owner, items)

   .. staticmethod:: validate_sku(sku)
