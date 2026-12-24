// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigLifecycleConfig({
  /// The time when cluster will be auto-deleted.
  /// A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds.
  /// Example: "2014-10-02T15:01:23.045123456Z".
  final pulumi.Input<String?>? autoDeleteTime,

  /// The time when cluster will be auto-stopped.
  /// A timestamp in RFC3339 UTC "Zulu" format, accurate to nanoseconds.
  /// Example: "2014-10-02T15:01:23.045123456Z".
  ///
  /// - - -
  final pulumi.Input<String?>? autoStopTime,

  /// The duration to keep the cluster alive while idling
  /// (no jobs running). After this TTL, the cluster will be deleted. Valid range: [300s, 1209600s].
  final pulumi.Input<String?>? idleDeleteTtl,

  /// Time when the cluster became idle
  /// (most recent job finished) and became eligible for deletion due to idleness.
  final pulumi.Input<String?>? idleStartTime,

  /// The duration to keep the cluster alive while idling
  /// (no jobs running). After this TTL, the cluster will be stopped. Valid range: [10m, 14d].
  final pulumi.Input<String?>? idleStopTtl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'autoDeleteTime': ?autoDeleteTime,
      'autoStopTime': ?autoStopTime,
      'idleDeleteTtl': ?idleDeleteTtl,
      'idleStartTime': ?idleStartTime,
      'idleStopTtl': ?idleStopTtl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      autoDeleteTime: pulumi.decodeOptionalInput(
        map['autoDeleteTime'],
        pulumi.decodeString,
      ),
      autoStopTime: pulumi.decodeOptionalInput(
        map['autoStopTime'],
        pulumi.decodeString,
      ),
      idleDeleteTtl: pulumi.decodeOptionalInput(
        map['idleDeleteTtl'],
        pulumi.decodeString,
      ),
      idleStartTime: pulumi.decodeOptionalInput(
        map['idleStartTime'],
        pulumi.decodeString,
      ),
      idleStopTtl: pulumi.decodeOptionalInput(
        map['idleStopTtl'],
        pulumi.decodeString,
      ),
    );
  }
}
