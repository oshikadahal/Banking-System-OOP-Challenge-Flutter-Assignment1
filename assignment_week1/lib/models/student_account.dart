

import 'bank_account.dart';

// The StudentAccount class represents a special type of account
// for students. It has no fees and a maximum balance limit of $5000.
class StudentAccount extends BankAccount {



  // The maximum allowed balance for student accounts
  static const double _maxBalance = 5000;




  StudentAccount(int accNo, String name, double balance)
      : super(accNo, name, balance);


  @override
  void deposit(double amount) {
    // Prevent deposit if it would make balance exceed $5000
    if (balance + amount > _maxBalance) {
      print("Cannot exceed maximum balance of \$$_maxBalance");
      return;
    }

    // Otherwise, deposit successfully
    balance += amount;

    // Log the transaction for history tracking
    addTransaction("Deposited \$${amount.toStringAsFixed(2)}");
  }
  
  @override
  void withdraw(double amount) {
    // TODO: implement withdraw
  }
  
  void addTransaction(String s) {}
}


  //
