// Importing the parent abstract class BankAccount
// This allows PremiumAccount to inherit its properties and abstract methods.
import 'bank_account.dart';

// Importing the interface InterestBearing
// This interface requires the class to implement the calculateInterest() method.
import 'interest_bearing.dart';



// PremiumAccount CLASS


// The PremiumAccount class represents a special type of bank account
// that earns interest and requires maintaining a minimum balance.
class PremiumAccount extends BankAccount implements InterestBearing {


  // CLASS CONSTANTS


  // Minimum balance requirement for PremiumAccount
  static const double _minimumBalance = 10000;

  // Annual interest rate (5%)
  static const double _interestRate = 0.05;


  // CONSTRUCTOR
  

  // It passes these values to the parent class BankAccount using 'super'.
  PremiumAccount(int accountNumber, String name, double balance)
      : super(accountNumber, name, balance);





  
  // Overrides the deposit() method from the abstract BankAccount class.
  @override
  void deposit(double amount) {
    if (amount > 0) {
      // Adds money to the account balance
      balance += amount;
      print("Deposited \$${amount.toStringAsFixed(2)}. "
            "New Balance: \$${balance.toStringAsFixed(2)}");
    } else {
      // Reject invalid deposits
      print("Invalid deposit amount!");
    }
  }


  @override
  void withdraw(double amount) {
    // Check if withdrawal keeps balance above minimum limit
    if (balance - amount < _minimumBalance) {
      print("Cannot withdraw below minimum balance of \$$_minimumBalance.");
    } else {
      // Valid withdrawal
      balance -= amount;
      print("Withdrew \$${amount.toStringAsFixed(2)}. "
            "Remaining Balance: \$${balance.toStringAsFixed(2)}");
    }
  }



  @override
  double calculateInterest() {
    return balance * _interestRate;
  }
  
  @override
  void applyInterest() {
    // TODO: implement applyInterest
  }
}
