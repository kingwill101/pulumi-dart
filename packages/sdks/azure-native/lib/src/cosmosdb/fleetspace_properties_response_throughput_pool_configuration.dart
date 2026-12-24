// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration for throughput pool in the fleetspace.
class const FleetspacePropertiesResponseThroughputPoolConfiguration({
  /// Maximum throughput for the pool.
  final pulumi.Input<int?>? maxThroughput,

  /// Minimum throughput for the pool.
  final pulumi.Input<int?>? minThroughput,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxThroughput': ?maxThroughput,
      'minThroughput': ?minThroughput,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxThroughput: pulumi.decodeOptionalInput(
        map['maxThroughput'],
        pulumi.decodeInt,
      ),
      minThroughput: pulumi.decodeOptionalInput(
        map['minThroughput'],
        pulumi.decodeInt,
      ),
    );
  }
}
