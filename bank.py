"""A Simple Banking System"""

class BankAccount:
    def __init__(self, owner: str, balance: int = 0):
        self.owner = owner
        self.balance = balance

    def deposit(self, amount: int):
        self.balance += amount
        print(f"Deposited {amount}. New balance: {self.balance}")

    def withdraw(self, amount: int):
        if amount <= self.balance:
            self.balance -= amount
            print(f"Withdrew {amount}. New balance: {self.balance}")
        else:
            print("Insufficient funds.")

    def check_balance(self):
        print(f"{self.owner}'s balance: {self.balance}")


# Run the example
if __name__ == "__main__":
    acc = BankAccount("Alice", 100)
    acc.deposit(50)
    acc.withdraw(30)
    acc.check_balance()
