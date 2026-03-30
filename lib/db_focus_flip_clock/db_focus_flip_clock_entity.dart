class FocusLabel {
  final int? id;
  final String name;
  final String color;
  final String createdAt;
  const FocusLabel({
    this.id,
    required this.name,
    required this.color,
    required this.createdAt,
  });
  factory FocusLabel.fromMap(Map<String, dynamic> map) {
    return FocusLabel(
      id: map['id'] as int?,
      name: map['name'] as String,
      color: map['color'] as String,
      createdAt: map['created_at'] as String,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'color': color,
      'created_at': createdAt,
    };
  }
}
class FocusRecord {
  final int? id;
  final String startTime;
  final String endTime;
  final int duration;
  final String mode;
  final int? labelId;
  final String createdAt;
  const FocusRecord({
    this.id,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.mode,
    this.labelId,
    required this.createdAt,
  });
  factory FocusRecord.fromMap(Map<String, dynamic> map) {
    return FocusRecord(
      id: map['id'] as int?,
      startTime: map['start_time'] as String,
      endTime: map['end_time'] as String,
      duration: map['duration'] as int,
      mode: map['mode'] as String,
      labelId: map['label_id'] as int?,
      createdAt: map['created_at'] as String,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'start_time': startTime,
      'end_time': endTime,
      'duration': duration,
      'mode': mode,
      'label_id': labelId,
      'created_at': createdAt,
    };
  }
}
class ExamSegment {
  final int? id;
  final String name;
  final int durationMinutes;
  final int sortOrder;
  final String createdAt;
  const ExamSegment({
    this.id,
    required this.name,
    required this.durationMinutes,
    required this.sortOrder,
    required this.createdAt,
  });
  factory ExamSegment.fromMap(Map<String, dynamic> map) {
    return ExamSegment(
      id: map['id'] as int?,
      name: map['name'] as String,
      durationMinutes: map['duration_minutes'] as int,
      sortOrder: map['sort_order'] as int,
      createdAt: map['created_at'] as String,
    );
  }
  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'name': name,
      'duration_minutes': durationMinutes,
      'sort_order': sortOrder,
      'created_at': createdAt,
    };
  }
}
