import 'dart:io';
void main() {
  List<List<String>> theater = List.generate(5, (index) {
    return List.filled(5, 'E');
  });
  Map<String, Map<String, String>> booking = {};

  print("Welcome To Our Theater");
  while (true) {
    print("\n1- to book new seat");
    print("2- show the theater seats");
    print("3- show users data");
    print("4- exit");

    stdout.write("input=>");
    String? choice = stdin.readLineSync();

    if (choice == null || choice.isEmpty) {
      print("Invalid input. Please try again.\n");
      continue;
    }
    int? c = int.tryParse(choice);

    if (c == 1) {
      stdout.write("Enter row (1-5) or 'exit' to quit: ");
      String? rows = stdin.readLineSync();

      if (rows == null || rows.toLowerCase() == 'exit') {
        print('');
        continue;
      }

      int? row = int.tryParse(rows);
      if (row == null || row < 1 || row > 5) {
        print("Invalid input. Please try again.\n");
        continue;
      }

      stdout.write("Enter column (1-5):");
      String? colums = stdin.readLineSync();

      int? colum = int.tryParse(colums ?? '');

      if (colum == null || colum < 1 || colum > 5) {
        print("Invalid column number. Try again.\n");
        continue;
      }

      int i = row - 1;
      int j = colum - 1;
      if (theater[i][j] == 'B') {
        print("This seat is already booked!\n");
        continue;
      }

      stdout.write("Enter your name: ");
      String? name = stdin.readLineSync();
      if (name == null || name.isEmpty) {
        print("Unknown");
      } else {
        print(name);
      }

      stdout.write("Enter your phone number: ");
      String? phone = stdin.readLineSync();
      if (phone == null || phone.isEmpty) {
        print("Unknown");
      } else {
        print(phone);
      }

      theater[i][j] ='B';
      booking["$row,$colum"] = {'name': name ?? '', 'phone': phone ?? ''};

      print("Seat booked successfully!\n");
    } else if (c == 2) {
      print("\nTheater Seats:");
      for (int i = 0; i < 5; i++) {
        for (int j = 0; j < 5; j++) {
          stdout.write("${theater[i][j]} ");
        }
        print('');
      }
      print('');
    } else if (c == 3) {
      print("\nUsers Booking Details:");
      if (booking.isEmpty) {
        print("No bookings yet.\n");
      } else {
        booking.forEach((seat, userData) {
          print("Seat $seat: ${userData['name']} - ${userData['phone']}");
        });
        print('');
      }
    }

    else if (choice == '4') {
      print("\nSee You Back");
      break;
    }

    else {
      print("Invalid choice, please try again.\n");
    }

    }
  }
