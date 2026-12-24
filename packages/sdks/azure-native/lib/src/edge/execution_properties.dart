// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Execution Properties
class const ExecutionProperties({
  /// Execution specification
  final pulumi.Input<dynamic>? specification,

  /// Workflow version of execution
  required final pulumi.Input<String> workflowVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'specification': ?specification,
      'workflowVersionId': workflowVersionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      specification: pulumi.decodeOptionalInput(
        map['specification'],
        (value) => value,
      ),
      workflowVersionId: pulumi.decodeInput(
        map['workflowVersionId'],
        pulumi.decodeString,
      ),
    );
  }
}
