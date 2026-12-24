// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectivityTestRunReachabilityDetailTraceStep({
  /// (Output)
  /// If this step leads to the final state Drop.
  required final pulumi.Input<bool> causesDrop,

  /// (Output)
  /// Description of the connectivity test step.
  required final pulumi.Input<String> description,

  /// (Output)
  /// Project ID of the connectivity test step.
  required final pulumi.Input<String> projectId,

  /// (Output)
  /// State of the connectivity test step.
  required final pulumi.Input<String> state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'causesDrop': causesDrop,
      'description': description,
      'projectId': projectId,
      'state': state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      causesDrop: pulumi.decodeInput(map['causesDrop'], pulumi.decodeBool),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      projectId: pulumi.decodeInput(map['projectId'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
    );
  }
}
