

// Abstract class - demonstrates ABSTRACTION
// This means you cannot create an object of BankAccount directly.

abstract class BankAccount {
  
  // ENCAPSULATION: These fields are marked as private (using underscore _),
  // so they cannot be accessed directly from outside the class.
  final int _accountNumber;         // Stores the unique account number
  final String _accountHolderName;  // Stores the name of the account holder
  double _balance;                  // Stores the balance amount in the account

  // Constructor - used to initialize account details when the object is created
  BankAccount(this._accountNumber, this._accountHolderName, this._balance);

  // Getters - allow controlled read-only access to private fields.
  // These methods return the private data safely.
  int get accountNumber => _accountNumber;
  String get accountHolderName => _accountHolderName;
  double get balance => _balance;

  // Setter - allows controlled modification of _balance.
  // It includes a validation check to make sure balance never becomes negative.
  set balance(double newBalance) {
    if (newBalance >= 0) {
      _balance = newBalance;
    } else {
      print("Error: Balance cannot be negative.");
    }
  }

  // Abstract methods - these are declared but NOT implemented here.
  // Every subclass (like SavingsAccount, CheckingAccount, etc.)
  // MUST provide its own implementation for these methods.
  void deposit(double amount);
  void withdraw(double amount);

  // Concrete (normal) method - shared by all account types.
  // Since this is implemented here, subclasses can use it directly.
  void displayAccountInfo() {
    print("\nAccount Info:");
    print("Account Number: $_accountNumber");
    print("Account Holder: $_accountHolderName");
    print("Balance: \$$_balance");
  }
}
