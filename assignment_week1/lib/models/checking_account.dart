

// Importing the base abstract class BankAccount
// This allows CheckingAccount to inherit all common properties and methods.
import 'bank_account.dart';

// The CheckingAccount class represents a type of bank account
// that allows the balance to go below zero (overdraft),
// but charges a fee when that happens.
class CheckingAccount extends BankAccount {

  // -------------------------------
  // CLASS CONSTANTS AND FIELDS
  // -------------------------------

  // Constant value for the overdraft fee (fixed charge when balance goes negative)


  // -------------------------------
  // CONSTRUCTOR
  // -------------------------------

  // This constructor receives the account number, holder name, and initial balance,
  // and passes them to the parent class (BankAccount) using 'super'.
  CheckingAccount(int accountNumber, String name, double balance)
      : super(accountNumber, name, balance);


  // -------------------------------
  // METHOD OVERRIDES
  // -------------------------------

  // Overrides the abstract deposit() method from BankAccount.
  // This defines how deposits work specifically for CheckingAccount.
  @override
  void deposit(double amount) {
    // Validate deposit amount (should be positive)
    if (amount > 0) {
      // Add amount to the account balance using the setter
      balance += amount;
      print("Deposited \$${amount.toStringAsFixed(2)}. "
          "New Balance: \$${balance.toStringAsFixed(2)}");
    } else {
      // If deposit amount is invalid
      print("Invalid deposit amount!");
    }
  }


  // Overrides the abstract withdraw() method from BankAccount.
  // This defines withdrawal behavior for CheckingAccount.
  @override
  void withdraw(double amount) {
    
  }
}