class Hlc {
  final DateTime timestamp;
  final int counter;
  final String nodeId;

  Hlc(this.timestamp, this.counter, this.nodeId);

  static Hlc parse(String hlcString) {
    final parts = hlcString.split(':');
    if (parts.length != 3) {
      throw FormatException('Invalid HLC string: $hlcString');
    }
    return Hlc(
      DateTime.parse(parts[0]),
      int.parse(parts[1]),
      parts[2],
    );
  }

  @override
  String toString() {
    return '${timestamp.toUtc().toIso8601String()}:${counter.toString().padLeft(4, '0')}:$nodeId';
  }

  bool isAfter(Hlc other) {
    if (timestamp.isAfter(other.timestamp)) return true;
    if (timestamp.isAtSameMomentAs(other.timestamp)) {
      if (counter > other.counter) return true;
      if (counter == other.counter) {
        return nodeId.compareTo(other.nodeId) > 0;
      }
    }
    return false;
  }

  bool isBefore(Hlc other) => other.isAfter(this);
}
