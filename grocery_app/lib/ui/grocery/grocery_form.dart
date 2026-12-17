
import 'package:flutter/material.dart';
import 'package:grocery_app/models/grocery.dart';

class GroceryForm extends StatefulWidget {
  const GroceryForm({super.key, required this.onCreate});

  final void Function(Grocery) onCreate;

  @override
  State<GroceryForm> createState() => _GroceryFormState();
}

class _GroceryFormState extends State<GroceryForm> {
  String itemName = "";

  final TextEditingController _quantityController = TextEditingController();

  @override
  void dispose() {
    _quantityController.dispose();
    super.dispose();  
  }

  int? get _quantity => int.tryParse(_quantityController.text.trim());

  bool get showMessage => itemName.isNotEmpty;
  bool get isValueValid => itemName.length >= 5 && itemName.contains("ronan");

  String get messageText =>
      isValueValid ? "Valid" : "5 chars min and should contain ronan";

  Color get messageColor => isValueValid ? Colors.green : Colors.red;

  String? get quantityError {
    final q = _quantity;
    if (q == null) return 'Must be a valid number';
    if (q < 5 || q > 10) {
      return 'Quantity must be between 5 and 10';
    }
    return null;
  }

  GroceryCategory itemCategory = GroceryCategory.fruit;

  bool get isFormValid => itemName.trim().isNotEmpty && quantityError == null;

  void onCreate() {
    final newItem = Grocery(
      name: itemName.trim(),
      quantity: _quantity!,
      category: itemCategory,
    );
    widget.onCreate(newItem);
  }

  void onCancel() {
    // Close the modal
    Navigator.pop(context);
  }

  void onNameChanged(String newValue) {
    setState(() {
      itemName = newValue;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add a new item", style: TextStyle(fontSize: 20)),
          TextField(
            decoration: InputDecoration(label: Text("Title")),
            onChanged: onNameChanged,
          ),
          if (showMessage)
            Text(messageText, style: TextStyle(color: messageColor)),

          TextField(
            controller: _quantityController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Quantity',
              errorText: _quantityController.text.isEmpty
                  ? null
                  : quantityError,
            ),
            onChanged: (_) => setState(() {}),
          ),

          DropdownButton<GroceryCategory>(
            value: itemCategory,
            items: [
              for (final category in GroceryCategory.values)
                DropdownMenuItem(
                  value: category,
                  child: Row(
                    children: [
                      Container(width: 16, height: 16, color: category.color),
                      const SizedBox(width: 8),
                      Text(category.label),
                    ],
                  ),
                ),
            ],
            onChanged: (GroceryCategory? newCategory) {
              if (newCategory == null) return;
              setState(() {
                itemCategory = newCategory;
              });
            },
          ),

          Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              ElevatedButton(onPressed: onCancel, child: Text("Cancel")),
              SizedBox(width: 10),

              ElevatedButton(
                onPressed: isFormValid ? onCreate : null,
                child: Text("Create"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
