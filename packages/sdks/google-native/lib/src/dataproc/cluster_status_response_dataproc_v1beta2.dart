// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The status of a cluster and its instances.
class const ClusterStatusResponseDataprocV1beta2({
  /// Optional details of cluster's state.
  required final pulumi.Input<String> detail,

  /// The cluster's state.
  required final pulumi.Input<String> state,

  /// Time when this state was entered (see JSON representation of Timestamp (https://developers.google.com/protocol-buffers/docs/proto3#json)).
  required final pulumi.Input<String> stateStartTime,

  /// Additional state information that includes status reported by the agent.
  required final pulumi.Input<String> substate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detail': detail,
      'state': state,
      'stateStartTime': stateStartTime,
      'substate': substate,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detail: pulumi.decodeInput(map['detail'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stateStartTime: pulumi.decodeInput(
        map['stateStartTime'],
        pulumi.decodeString,
      ),
      substate: pulumi.decodeInput(map['substate'], pulumi.decodeString),
    );
  }
}
