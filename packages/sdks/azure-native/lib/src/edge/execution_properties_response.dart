// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_status_response.dart';

/// Execution Properties
class const ExecutionPropertiesResponse({
  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,

  /// Execution specification
  final pulumi.Input<dynamic>? specification,

  /// Status of Execution
  required final pulumi.Input<ExecutionStatusResponse> status,

  /// Workflow version of execution
  required final pulumi.Input<String> workflowVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'specification': ?specification,
      'status':
          pulumi.Input.mapInputValue<
            ExecutionStatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'workflowVersionId': workflowVersionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      specification: pulumi.decodeOptionalInput(
        map['specification'],
        (value) => value,
      ),
      status: pulumi.decodeObjectInput(
        map['status'],
        ExecutionStatusResponse.fromMap,
      ),
      workflowVersionId: pulumi.decodeInput(
        map['workflowVersionId'],
        pulumi.decodeString,
      ),
    );
  }
}
