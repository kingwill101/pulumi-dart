// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// ExecutionV2 Properties
class const ExecutionV2Properties({
  /// ExecutionV2 specification
  final pulumi.Input<dynamic>? specification,

  /// Workflow version of ExecutionV2
  final pulumi.Input<String?>? workflowVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'specification': ?specification,
      'workflowVersionId': ?workflowVersionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specification: pulumi.decodeOptionalInput(
        map['specification'],
        (value) => value,
      ),
      workflowVersionId: pulumi.decodeOptionalInput(
        map['workflowVersionId'],
        pulumi.decodeString,
      ),
    );
  }
}
