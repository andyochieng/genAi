"""A Simple Banking System"""

obj BankAccount {
    has owner: str, balance: int = 0;

    def deposit(amount: int) {
        self.balance += amount;
        print(f"Deposited {amount}. New balance: {self.balance}");
    }

    def withdraw(amount: int) {
        if amount <= self.balance {
            self.balance -= amount;
            print(f"Withdrew {amount}. New balance: {self.balance}");
        } else {
            print("Insufficient funds.");
        }
    }

    def check_balance {
        print(f"{self.owner}'s balance: {self.balance}");
    }
}

# Run the example
with entry {
    acc = BankAccount("Alice", 100);
    acc.deposit(50);
    acc.withdraw(30);
    acc.check_balance();
}
