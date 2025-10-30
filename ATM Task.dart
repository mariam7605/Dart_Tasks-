import 'dart:io';

void main() {
  int balance = 1000;
  print("Welcome to Simple ATM");
  print("Your starting balance is $balance");

  while (true) {
    print("\nChoose an option:");
    print("1. Check Balance");
    print("2. Withdraw");
    print("3. Deposit");
    print("4. Exit");

    print("Enter choice: ");
    int? choice = int.tryParse(stdin.readLineSync() ?? "");

    if (choice == 1) {
      print("Your current balance is $balance");
    } else if (choice == 2) {
      print("Enter amount to withdraw: ");
      int? wAmount = int.tryParse(stdin.readLineSync() ?? "");

      if (wAmount == null) {
        print("Invalid input!");
      } else if (wAmount > balance) {
        print("Insufficient balance! Your current balance is $balance");
      } else {
        balance -= wAmount;
        print("Withdraw successful! Your current balance is $balance");
      }
    } else if (choice == 3) {
      print("Enter amount to deposit: ");
      int? dAmount = int.tryParse(stdin.readLineSync() ?? "");

      if (dAmount == null || dAmount <= 0) {
        print("Invalid amount");
      } else {
        balance += dAmount;
        print("Deposit successful! Your current balance is $balance");
      }
    } else if (choice == 4) {
      print("Thank you for using the ATM!");
      break;
    } else {
      print("Invalid choice!");
    }
  }
}
