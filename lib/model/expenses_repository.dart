import 'package:money/model/expense_model.dart';
import 'package:shared_database/shared_database.dart';

class ExpenseRepository {
  static const collectionName = 'expenses';

  Future<void> initialize() => SharedDatabase.ensureCollection(collectionName);

  Stream<List<Expense>> watchExpenses() {
    return SharedDatabase.watchCollection(collectionName).map(
      (records) => records.map(_expenseFromRecord).toList(),
    );
  }

  Future<List<Expense>> getExpenses() async {
    final records = await SharedDatabase.getAll(collectionName);
    return records.map(_expenseFromRecord).toList();
  }

  Future<String> saveExpense(Expense expense) {
    return SharedDatabase.put(
      collectionName,
      expense.toJson(),
      id: expense.isPersisted ? expense.id : null,
    );
  }

  Future<void> deleteExpense(String id) {
    return SharedDatabase.removeById(collectionName, id);
  }

  Expense _expenseFromRecord(SharedRecord record) {
    return Expense.fromJson(record.id, record.data);
  }
}