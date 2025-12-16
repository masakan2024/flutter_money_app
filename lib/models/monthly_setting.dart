class MonthlySetting {
  final int id;
  final int userId;
  final int monthKey; //YYYYMM形式の月キー
  final double budgetLimit; //予算額

  MonthlySetting({
    required this.id,
    required this.userId,
    required this.monthKey,
    required this.budgetLimit,
  });
}
