//==================== Traffic Fine Calsulator ==========================
import 'dart:io';

void main() {
  stdout.write("Enter Speed Limit :");
  String SpeedLimit = stdin.readLineSync() ?? '';
  int? S1 = int.tryParse(SpeedLimit);

  stdout.write("Enter Actual Limit :");
  String ActualSpeed = stdin.readLineSync() ?? '';
  int? S2 = int.tryParse(ActualSpeed);

  stdout.write("Do you have a license? (yes/no): ");
  String answer = stdin.readLineSync() ?? '';
  bool License = (answer.toLowerCase() == 'yes');

  int difference = (S2 ?? 0) - (S1 ?? 0);
  int fine =0;

  if (difference >= 1 && difference <= 20) {
    fine = 500;
    if (!License) {
      fine += 500;
    }
  } else if (difference > 20) {
    fine = 1000;
    if (!License) {
      fine += 500;
    }
  }
  print("Your Fine is $fine ");
}