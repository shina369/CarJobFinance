import '../constants/app_constants.dart';

/// Label shown for a stored expense category. The stored value stays in Portuguese
/// (it is persisted in the database); only the display is translated.
String localizedExpenseCategory(
        String category, String Function(String key) tr) =>
    AppConstants.expenseCategories.contains(category)
        ? tr('expenseCategory.$category')
        : category;
