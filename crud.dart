import 'dart:io';

class Product {
  double price;
  double registrationFee;
  double insuranceFee;
  double yearlyTax;
  double transferFee;

  Product({
    required this.price,
    required this.registrationFee,
    required this.insuranceFee,
    required this.yearlyTax,
    required this.transferFee,
  });

  double getTotalExpense() {
    return price +
        registrationFee +
        insuranceFee +
        yearlyTax +
        transferFee;
  }

  void display() {
    print("\n--- Product Details (Home Appliance) ---");
    print("Price: $price");
    print("Registration Fee: $registrationFee");
    print("Insurance Fee: $insuranceFee");
    print("Yearly Tax: $yearlyTax");
    print("Transfer Fee: $transferFee");
    print("Total Expense: ${getTotalExpense()}");
  }
}

void main() {
  Product? product;

  while (true) {
    print("\n===== Expense Manager =====");
    print("1. Create Product");
    print("2. Read Product");
    print("3. Update Product");
    print("4. Delete Product");
    print("5. Exit");

    stdout.write("Enter choice: ");
    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        stdout.write("Enter Price: ");
        double price = double.parse(stdin.readLineSync()!);

        stdout.write("Enter Registration Fee: ");
        double reg = double.parse(stdin.readLineSync()!);

        stdout.write("Enter Insurance Fee: ");
        double ins = double.parse(stdin.readLineSync()!);

        stdout.write("Enter Yearly Tax: ");
        double tax = double.parse(stdin.readLineSync()!);

        stdout.write("Enter Transfer Fee: ");
        double trans = double.parse(stdin.readLineSync()!);

        product = Product(
          price: price,
          registrationFee: reg,
          insuranceFee: ins,
          yearlyTax: tax,
          transferFee: trans,
        );

        print("Product added successfully!");
        break;

      case 2:
        if (product != null) {
          product.display();
        } else {
          print("No product found!");
        }
        break;

      case 3:
        if (product != null) {
          print("\n--- Update Menu ---");
          print("1. Price");
          print("2. Registration Fee");
          print("3. Insurance Fee");
          print("4. Yearly Tax");
          print("5. Transfer Fee");

          stdout.write("Choose field to update: ");
          int updateChoice = int.parse(stdin.readLineSync()!);

          stdout.write("Enter new value: ");
          double newValue = double.parse(stdin.readLineSync()!);

          switch (updateChoice) {
            case 1:
              product.price = newValue;
              break;
            case 2:
              product.registrationFee = newValue;
              break;
            case 3:
              product.insuranceFee = newValue;
              break;
            case 4:
              product.yearlyTax = newValue;
              break;
            case 5:
              product.transferFee = newValue;
              break;
            default:
              print("Invalid choice!");
          }

          print("Product updated successfully!");
        } else {
          print("No product to update!");
        }
        break;

      case 4:
        if (product != null) {
          product = null;
          print("Product deleted successfully!");
        } else {
          print("No product to delete!");
        }
        break;

      case 5:
        print("Exiting program...");
        return;

      default:
        print("Invalid choice! Try again.");
    }
  }
}