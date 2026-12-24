// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FleetComputeCapacity({
  /// Number of currently available instances that can be used to stream sessions.
  final pulumi.Input<int?>? available,

  /// Desired number of streaming instances.
  final pulumi.Input<int?>? desiredInstances,

  /// Desired number of user sessions for a multi-session fleet. This is not allowed for single-session fleets.
  final pulumi.Input<int?>? desiredSessions,

  /// Number of instances in use for streaming.
  final pulumi.Input<int?>? inUse,

  /// Total number of simultaneous streaming instances that are running.
  final pulumi.Input<int?>? running,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': ?available,
      'desiredInstances': ?desiredInstances,
      'desiredSessions': ?desiredSessions,
      'inUse': ?inUse,
      'running': ?running,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      available: pulumi.decodeOptionalInput(map['available'], pulumi.decodeInt),
      desiredInstances: pulumi.decodeOptionalInput(
        map['desiredInstances'],
        pulumi.decodeInt,
      ),
      desiredSessions: pulumi.decodeOptionalInput(
        map['desiredSessions'],
        pulumi.decodeInt,
      ),
      inUse: pulumi.decodeOptionalInput(map['inUse'], pulumi.decodeInt),
      running: pulumi.decodeOptionalInput(map['running'], pulumi.decodeInt),
    );
  }
}
