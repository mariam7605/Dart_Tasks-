import 'dart:io';

void main() {
  print("Welcome to Smart Grocery System");
  List<Map<String, dynamic>> products = [];
  Map<String, Map<String, dynamic>> invoices = {};

  while (true) {
    print("Press 1 to add new product");
    print("Press 2 to show all products");
    print("Press 3 to update product quantity");
    print("Press 4 to buy products");
    print("Press 5 to show all invoices");
    print("Press 6 to exit");

    stdout.write("input=>");
    String? choice = stdin.readLineSync();

    if (choice == null || choice.isEmpty) {
      print("Invalid input. Please try again.\n");
      continue;
    }
    int? c = int.tryParse(choice);

    if (c == 1) {
      stdout.write("Enter product name:");
      String? name = stdin.readLineSync();
      if (name == null || name.isEmpty) {
        print("Invalid input. Please try again.\n");
        continue;
      }

      stdout.write("Enter price:");
      String? price = stdin.readLineSync();
      int? p = int.tryParse(price ?? '');
      if (p == null || p <= 0) {
        print("Invalid input. Please try again.\n");
        continue;
      }

      stdout.write("Enter quantity:");
      String? quan = stdin.readLineSync();
      int? q = int.tryParse(quan ?? '');
      if (q == null || q <= 0) {
        print("Invalid input. Please try again.\n");
        continue;
      }
      products.add({"name": name, "price": p, "qty": q});

      print("Product added successfully!\n");
    } else if (c == 2) {
      if (products.isEmpty) {
        print("No products yet.\n");
      } else {
        print("Products List:");
        int index = 1;
        products.forEach((product) {
          print(
            "$index.${product['name']} -Price:${product['price']} -Qty ${product['qty']}",
          );
          index++;
        });
        print("\t");
      }
    } else if (c == 3) {
      stdout.write("Enter product name: ");
      String? name = stdin.readLineSync();

      if (name == null || name.isEmpty) {
        print("Invalid input.\n");
        continue;
      }
      bool found = false;
      for (int i = 0; i < products.length; i++) {
        if (products[i]['name'] == name) {
          found = true;
          stdout.write("Enter new quantity: ");
          String? newQ = stdin.readLineSync();
          int? newQty = int.tryParse(newQ ?? '');
          if (newQty == null || newQty <= 0) {
            print("Invalid quantity.\n");
            break;
          }
          products[i]['qty'] = newQty;
          print("Quantity updated successfully!\n");
          break;
        }
      }
      if (found == false) {
        print("Product not found!\n");
      }
    } else if (c == 4) {
      if (products.isEmpty) {
        print("No products available to buy.\n");
        continue;
      }
      stdout.write("Enter your name: ");
      String? customerName = stdin.readLineSync();
      if (customerName == null || customerName.isEmpty) {
        print("Invalid name.\n");
        continue;
      }

      List<Map<String, dynamic>> cart = [];
      int total = 0;

      while (true) {
        stdout.write("Enter product name (or 'done' to finish): ");
        String? pname = stdin.readLineSync();

        if (pname == null || pname.toLowerCase() == 'done') {
          break;
        }
        Map<String, dynamic>? foundProduct;
        for (var product in products) {
          if (product['name'] == pname) {
            foundProduct = product;
            break;
          }
        }
        if (foundProduct == null) {
          print("Product not found!\n");
          continue;
        }
        stdout.write("Enter quantity: ");
        String? qInput = stdin.readLineSync();
        int? qty = int.tryParse(qInput ?? '');
        if (qty == null || qty <= 0) {
          print("Invalid quantity.\n");
          continue;
        }
        if (qty > foundProduct['qty']) {
          print("Not enough quantity in stock!\n");
          continue;
        }
        foundProduct['qty'] -= qty;
        int price = foundProduct['price'];
        int totalItem = price * qty;
        total += totalItem;
        cart.add({
          "name": pname,
          "qty": qty,
          "price": price,
          "total": totalItem,
        });
        print("Added $qty x $pname to your cart.\n");
      }
      if (cart.isNotEmpty) {
        print("Your total = $total");
        String invoiceId = "Invoice #${invoices.length + 1}";
        invoices[invoiceId] = {customerName: cart, "final_total": total};
        print("Invoice saved successfully!\n");
      } else {
        print("No items purchased.\n");
      }
    } else if (c == 5) {
      if (invoices.isEmpty) {
        print("No invoices yet.\n");
      } else {
        print("All Invoices:");
        invoices.forEach((invoiceId, invoiceData) {
          print("\n$invoiceId:");
          invoiceData.forEach((key, value) {
            if (key == "final_total") return;
            String customerName = key;
            print("Customer: $customerName");
            print("Items:");
            List items = value as List;
            for (var item in items) {
              print("- ${item['name']} x${item['qty']} = ${item['total']}");
            }
          });

          print("Total = ${invoiceData['final_total']}\n");
          print('------------------------');
        });
      }
    } else if (c == 6) {
      print("Thank you for shopping with us!");
      break;
    } else {
      print("Invalid choice, please try again.\n");
    }
  }
}
