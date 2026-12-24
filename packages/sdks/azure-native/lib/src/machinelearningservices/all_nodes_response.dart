// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// All nodes means the service will be running on all of the nodes of the job
class const AllNodesResponse({
  /// The enumerated types for the nodes value
  /// Expected value is 'All'.
  required final pulumi.Input<String> nodesValueType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nodesValueType': nodesValueType};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nodesValueType: pulumi.decodeInput(
        map['nodesValueType'],
        pulumi.decodeString,
      ),
    );
  }
}
