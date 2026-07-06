import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../services/api_service.dart';

class AddEditScreen extends StatefulWidget {
  final Expense? expense;

  const AddEditScreen({
    super.key,
    this.expense,
  });

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _formKey = GlobalKey<FormState>();

  final ApiService api = ApiService();

  late TextEditingController nameController;
  late TextEditingController amountController;
  late TextEditingController categoryController;

  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    nameController = TextEditingController(
      text: widget.expense?.name ?? "",
    );

    amountController = TextEditingController(
      text: widget.expense?.amount.toString() ?? "",
    );

    categoryController = TextEditingController(
      text: widget.expense?.category ?? "",
    );
  }

  Future<void> saveExpense() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    Expense expense = Expense(
      id: widget.expense?.id,
      name: nameController.text.trim(),
      amount: int.parse(amountController.text.trim()),
      category: categoryController.text.trim(),
    );

    try {
      if (widget.expense == null) {
        await api.addExpense(expense);
      } else {
        await api.updateExpense(widget.expense!.id!, expense);
      }

      if (mounted) {
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    nameController.dispose();
    amountController.dispose();
    categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool editing = widget.expense != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          editing ? "Edit Expense" : "Add Expense",
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Expense Name",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter expense name";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: amountController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Amount",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter amount";
                  }

                  if (int.tryParse(value) == null) {
                    return "Invalid amount";
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              TextFormField(
                controller: categoryController,
                decoration: const InputDecoration(
                  labelText: "Category",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Enter category";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: isLoading ? null : saveExpense,

                  child: Padding(
                    padding: const EdgeInsets.all(15),

                    child: Text(
                      editing ? "Update Expense" : "Add Expense",
                    ),
                  ),
                ),
              ),

              if (isLoading)
                const Padding(
                  padding: EdgeInsets.only(top: 20),
                  child: CircularProgressIndicator(),
                ),
            ],
          ),
        ),
      ),
    );
  }
}