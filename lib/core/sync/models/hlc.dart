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

  /// Generate a new HLC for sending an event, advancing the clock based on physical time.
  Hlc send(DateTime physicalTime) {
    if (physicalTime.isAfter(timestamp)) {
      return Hlc(physicalTime, 0, nodeId);
    }
    return Hlc(timestamp, counter + 1, nodeId);
  }

  /// Merge with a remote HLC, without advancing the clock for a new local event.
  Hlc merge(Hlc remote, DateTime physicalTime) {
    if (physicalTime.isAfter(timestamp) && physicalTime.isAfter(remote.timestamp)) {
      return Hlc(physicalTime, 0, nodeId);
    }

    if (timestamp.isAtSameMomentAs(remote.timestamp)) {
      final maxCounter = counter > remote.counter ? counter : remote.counter;
      return Hlc(timestamp, maxCounter, nodeId);
    }

    if (timestamp.isAfter(remote.timestamp)) {
      return Hlc(timestamp, counter, nodeId);
    } else {
      return Hlc(remote.timestamp, remote.counter, nodeId);
    }
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Hlc &&
          runtimeType == other.runtimeType &&
          timestamp.isAtSameMomentAs(other.timestamp) &&
          counter == other.counter &&
          nodeId == other.nodeId;

  @override
  int get hashCode => timestamp.hashCode ^ counter.hashCode ^ nodeId.hashCode;
}
