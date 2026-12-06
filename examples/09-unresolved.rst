Scenario 9: names sigdrift can't check here (unresolved)
=========================================================

``shop.windows_only`` imports ``winreg``, which only exists on Windows, and
``shop.Basket`` exists only in these docs. sigdrift never guesses a
substitute: it reports them as unresolved. Run with ``-v`` to list them, and
use ``--alias shop.Basket=shop.Cart`` for a name that exists only in the docs.

.. module:: shop.windows_only

.. function:: registry_path(key, *, hive="HKCU")

.. module:: shop

.. class:: Basket(owner, *, colour="red")
