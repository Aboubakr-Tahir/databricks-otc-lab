from src.data_generator.crm import generate_accounts


def main():
    accounts = generate_accounts(1000)

    print("Total accounts:", len(accounts))

    for account in accounts[:5]:
        print(account)


if __name__ == "__main__":
    main()
