class Seat {
  final int row;
  final int column;
  final bool isBooked;

  const Seat({
    required this.row,
    required this.column,
    required this.isBooked,
  });

  String get label => '${String.fromCharCode(65 + row)}${column + 1}';
}


