// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const InstanceEffectiveReplicationReplica({
  /// (Output)
  /// Output only. The timestamp of the latest replication snapshot taken on the active instance and is already replicated safely.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits.
  /// Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z"
  final pulumi.Input<String?>? lastActiveSyncTime,

  /// The peer instance.
  final pulumi.Input<String?>? peerInstance,

  /// (Output)
  /// Output only. The replica state
  final pulumi.Input<String?>? state,

  /// (Output)
  /// Output only. Additional information about the replication state, if available.
  final pulumi.Input<List<String>?>? stateReasons,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastActiveSyncTime': ?lastActiveSyncTime,
      'peerInstance': ?peerInstance,
      'state': ?state,
      'stateReasons': ?stateReasons,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastActiveSyncTime: pulumi.decodeOptionalInput(
        map['lastActiveSyncTime'],
        pulumi.decodeString,
      ),
      peerInstance: pulumi.decodeOptionalInput(
        map['peerInstance'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      stateReasons: pulumi.decodeOptionalInput(
        map['stateReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
