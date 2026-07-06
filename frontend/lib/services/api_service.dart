import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/expense.dart';

class ApiService {

  // Android Emulator
  static const String baseUrl = "http://10.0.2.2:8000";

  Future<List<Expense>> getExpenses() async {

    final response = await http.get(
      Uri.parse("$baseUrl/expenses"),
    );

    if (response.statusCode == 200) {

      List data = jsonDecode(response.body);

      return data
          .map((expense) => Expense.fromJson(expense))
          .toList();
    }

    throw Exception("Failed to load expenses");
  }

  Future<void> addExpense(Expense expense) async {

    final response = await http.post(
      Uri.parse("$baseUrl/expenses"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(expense.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to add expense");
    }
  }

  Future<void> updateExpense(
      int id,
      Expense expense,
      ) async {

    final response = await http.put(
      Uri.parse("$baseUrl/expenses/$id"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(expense.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to update expense");
    }
  }

  Future<void> deleteExpense(int id) async {

    final response = await http.delete(
      Uri.parse("$baseUrl/expenses/$id"),
    );

    if (response.statusCode != 200) {
      throw Exception("Failed to delete expense");
    }
  }
}