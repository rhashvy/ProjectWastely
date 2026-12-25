class SmartBin {
  final String id;
  final String location;
  int percentage;
  int itemCount;

  SmartBin({
    required this.id,
    required this.location,
    required this.percentage,
    required this.itemCount,
  });

  String get statusLabel {
    if (percentage >= 85) return 'Penuh';
    if (percentage >= 45) return 'Aman';
    return percentage == 0 ? 'Kosong' : 'Aman';
  }
}

class AppNotification {
  final String id;
  final String binId;
  final String title;
  final String description;
  final String time;
  final String type; // 'danger', 'warning', 'success'
  bool isRead;

  AppNotification({
    required this.id,
    required this.binId,
    required this.title,
    required this.description,
    required this.time,
    required this.type,
    this.isRead = false,
  });
}