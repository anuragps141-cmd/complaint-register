// ATTENDANCE UI MODULE START

/// Returns a date-only key in "yyyy-MM-dd" format.
///
/// Useful for Firestore document IDs or grouping.
String dateOnlyKey(DateTime dt) {
  final y = dt.year.toString().padLeft(4, '0');
  final m = dt.month.toString().padLeft(2, '0');
  final d = dt.day.toString().padLeft(2, '0');
  return "$y-$m-$d";
}

// ATTENDANCE UI MODULE END
