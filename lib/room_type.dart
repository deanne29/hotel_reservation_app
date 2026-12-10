
enum RoomType {
  single,
  double,
  family,
}

extension RoomTypeExtension on RoomType {
  String get displayName {
    switch (this) {
      case RoomType.single:
        return 'Single Room';
      case RoomType.double:
        return 'Double Room';
      case RoomType.family:
        return 'Family Room';
    }
  }
}
