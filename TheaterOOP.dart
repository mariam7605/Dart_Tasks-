import 'dart:io';

class User {
  String? name;
  String? phone;

  User(this.name, this.phone);

  void Display() {
    print("Name: $name | Phone: $phone");
  }
}

class Seat {
  bool _isBooked = false;
  User? _user;

  void bookSeat(User user) {
    if (!_isBooked) {
      _isBooked = true;
      _user = user;
    } else {
      print("This seat is already booked!");
    }
  }

  bool get isBooked => _isBooked;
  User? get user => _user;

  String get display => _isBooked ? 'B' : 'E';
}

class Theater {
  late List<List<Seat>> seats;
  Theater() {
    seats = List.generate(5, (_) => List.generate(5, (_) => Seat()));
  }

  void showSeats() {
    print("\nTheater Seats (E = Empty, B = Booked):");
    for (int i = 0; i < seats.length; i++) {
      for (int j = 0; j < seats[i].length; j++) {
        stdout.write("${seats[i][j].display} ");
      }
      print('');
    }
  }

  bool bookSeat(int r, int c, User user) {
    if (r < 1 || r > 5 || c < 1 || c > 5) {
      print("Invalid seat position!");
      return false;
    }

    Seat seat = seats[r - 1][c - 1];
    if (seat.isBooked) {
      print("This seat is already booked!");
      return false;
    }

    seat.bookSeat(user);
    print("Seat ($r, $c) booked successfully for ${user.name}!\n");
    return true;
  }

  void showUserBookings() {
    print("\nUser Booking Details:");
    bool found = false;
    for (int i = 0; i < 5; i++) {
      for (int j = 0; j < 5; j++) {
        Seat seat = seats[i][j];
        if (seat.isBooked && seat.user != null) {
          found = true;
           print("Seat (${i + 1}, ${j + 1}) - ${seat.user!.name} (${seat.user!.phone})");
        }
      }
    }
    if (!found) print("No bookings yet.\n");
  }
}


void main() {
  Theater theater = Theater();
  print("Welcome To Our Theater");

  while (true) {
    print("\n1- Book a new seat");
    print("2- Show the theater seats");
    print("3- Show users data");
    print("4- Exit");

    stdout.write("Input => ");
    String? choice = stdin.readLineSync();

    if (choice == '1') {
      stdout.write("Enter row (1-5): ");
      int? row = int.tryParse(stdin.readLineSync() ?? '');
      stdout.write("Enter column (1-5): ");
      int? col = int.tryParse(stdin.readLineSync() ?? '');

      if (row == null || col == null) {
        print("Invalid input!");
        continue;
      }

      stdout.write("Enter your name: ");
      String name = stdin.readLineSync() ?? "Unknown";

      stdout.write("Enter your phone: ");
      String phone = stdin.readLineSync() ?? "Unknown";

      User user = User(name, phone);
      theater.bookSeat(row, col, user);
    } else if (choice == '2') {
      theater.showSeats();
    } else if (choice == '3') {
      theater.showUserBookings();
    } else if (choice == '4') {
      print("\nSee You Back!");
      break;
    } else {
      print("Invalid choice, please try again.");
    }
  }
}