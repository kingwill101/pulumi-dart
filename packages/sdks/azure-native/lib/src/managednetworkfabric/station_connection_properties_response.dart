// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Station Connection Properties.
class StationConnectionPropertiesResponse {
  /// Connection keepalive idle time in seconds
  final pulumi.Input<int?>? keepaliveIdleTime;

  /// Probe count, default value is 10
  final pulumi.Input<int?>? probeCount;

  /// Probe interval in seconds, default value is 60
  final pulumi.Input<int?>? probeInterval;

  /// Creates a new [StationConnectionPropertiesResponse].
  /// [keepaliveIdleTime] Connection keepalive idle time in seconds
  /// [probeCount] Probe count, default value is 10
  /// [probeInterval] Probe interval in seconds, default value is 60
  new({
    pulumi.Input<int?>? keepaliveIdleTime,
    pulumi.Input<int?>? probeCount,
    pulumi.Input<int?>? probeInterval,
  }) : keepaliveIdleTime = keepaliveIdleTime ?? pulumi.Input.fromValue(180),
       probeCount = probeCount ?? pulumi.Input.fromValue(10),
       probeInterval = probeInterval ?? pulumi.Input.fromValue(60);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keepaliveIdleTime': ?keepaliveIdleTime,
      'probeCount': ?probeCount,
      'probeInterval': ?probeInterval,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keepaliveIdleTime: pulumi.decodeOptionalInput(
        map['keepaliveIdleTime'],
        pulumi.decodeInt,
      ),
      probeCount: pulumi.decodeOptionalInput(
        map['probeCount'],
        pulumi.decodeInt,
      ),
      probeInterval: pulumi.decodeOptionalInput(
        map['probeInterval'],
        pulumi.decodeInt,
      ),
    );
  }
}
