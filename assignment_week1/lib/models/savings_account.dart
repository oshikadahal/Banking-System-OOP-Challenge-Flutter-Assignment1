

// Importing the abstract base class and interface
import 'bank_account.dart';        // Contains BankAccount abstract class
import 'interest_bearing.dart';    // Contains InterestBearing interface

// SavingsAccount is a child class that INHERITS from BankAccount (extends)
// and also IMPLEMENTS InterestBearing (for earning interest).
class SavingsAccount extends BankAccount implements InterestBearing {



  // Minimum balance requirement for a savings account
  static const double _minimumBalance = 500;

  // Fixed interest rate (2%)
  static const double _interestRate = 0.02;

  // Keeps track of how many times user has withdrawn this month
  int _withdrawalCount = 0;

  // Withdrawal limit (3 times per month)
  static const int _withdrawalLimit = 3;



  // Constructor calls the superclass (BankAccount) constructor
  // using 'super' to initialize inherited fields
  SavingsAccount(int accountNumber, String name, double balance)
      : super(accountNumber, name, balance);




  // Override deposit() from BankAccount
  @override
  void deposit(double amount) {
    // Check if amount is positive
    if (amount > 0) {
      // Add amount to balance using the setter from BankAccount
      balance += amount;
      print("Deposited \$${amount.toStringAsFixed(2)}. "
          "New Balance: \$${balance.toStringAsFixed(2)}");
    } else {
      // Invalid deposit
      print("Invalid deposit amount!");
    }
  }


  // Override withdraw() from BankAccount
  @override
  void withdraw(double amount) {
    // Check if monthly withdrawal limit has been reached
    if (_withdrawalCount >= _withdrawalLimit) {
      print("Withdrawal limit reached (3 per month).");
      return; // Stop further execution
    }

    // Check if withdrawal keeps balance above minimum requirement
    if (balance - amount < _minimumBalance) {
      print("Cannot withdraw. Minimum balance of \$$_minimumBalance required.");
    } else {
      // Deduct the amount from balance
      balance -= amount;
      // Increment withdrawal count
      _withdrawalCount++;
      print("Withdrew \$${amount.toStringAsFixed(2)}. "
          "Remaining Balance: \$${balance.toStringAsFixed(2)}");
    }
  }


  // Implement the calculateInterest() method from InterestBearing interface
  // This shows how polymorphism works: different accounts can have different rates
  @override
  double calculateInterest() {
    return balance * _interestRate;
  }
  
  @override
  void applyInterest() {
    // TODO: implement applyInterest
  }
}
