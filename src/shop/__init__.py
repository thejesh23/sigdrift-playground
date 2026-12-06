"""A tiny fake shop, used to try sigdrift. Every name here is documented in docs/."""


def total(prices, *, tax_rate=0.0):
    """Sum prices and add tax."""
    return sum(prices) * (1 + tax_rate)


def apply_discount(price, percent):
    """Take ``percent`` off ``price``."""
    return price * (1 - percent / 100)


def round_price(amount, /, ndigits=2):
    """Round a price. ``amount`` is positional-only."""
    return round(amount, ndigits)


def log(message, *args, **kwargs):
    """Accepts any extra positional and keyword arguments."""
    return message


class Cart:
    """A shopping cart."""

    def __init__(self, owner, *, currency="USD"):
        self.owner = owner
        self.currency = currency
        self.items = []

    def add(self, product, quantity=1):
        self.items.append((product, quantity))

    @classmethod
    def from_items(cls, owner, items):
        cart = cls(owner)
        for item in items:
            cart.add(item)
        return cart

    @staticmethod
    def validate_sku(sku):
        return sku.isalnum()


class GiftCart(Cart):
    """A cart for gifts; same constructor as Cart."""
