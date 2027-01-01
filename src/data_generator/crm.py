import random

from faker import Faker

fake = Faker("fr_FR")

Faker.seed(42)
random.seed(42)


def generate_accounts(n=1000):
    accounts = []

    for i in range(1, n + 1):
        account = (
            f"C{i:04d}",
            fake.company(),
            f"TAX-{i:04d}",
            random.choices(
                ["SMB", "PME", "Enterprise"],
                weights=[30, 50, 20],
            )[0],
            random.choice(
                ["Casablanca", "Rabat", "Tanger", "Agadir", "Marrakech"]
            ),
        )
        accounts.append(account)

    return accounts
