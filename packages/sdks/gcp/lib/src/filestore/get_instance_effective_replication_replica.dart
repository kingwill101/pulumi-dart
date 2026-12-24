// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetInstanceEffectiveReplicationReplica({
  /// Output only. The timestamp of the latest replication snapshot taken on the active instance and is already replicated safely.
  /// A timestamp in RFC3339 UTC "Zulu" format, with nanosecond resolution and up to nine fractional digits.
  /// Examples: "2014-10-02T15:01:23Z" and "2014-10-02T15:01:23.045123456Z"
  required final pulumi.Input<String> lastActiveSyncTime,

  /// The peer instance.
  required final pulumi.Input<String> peerInstance,

  /// Output only. The replica state
  required final pulumi.Input<String> state,

  /// Output only. Additional information about the replication state, if available.
  required final pulumi.Input<List<String>> stateReasons,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastActiveSyncTime': lastActiveSyncTime,
      'peerInstance': peerInstance,
      'state': state,
      'stateReasons': stateReasons,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastActiveSyncTime: pulumi.decodeInput(
        map['lastActiveSyncTime'],
        pulumi.decodeString,
      ),
      peerInstance: pulumi.decodeInput(
        map['peerInstance'],
        pulumi.decodeString,
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateReasons: pulumi.decodeInput(
        map['stateReasons'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
