// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'execution_v2_status_response.dart';

/// ExecutionV2 Properties
class const ExecutionV2PropertiesResponse({
  /// Provisioning state of resource
  required final pulumi.Input<String> provisioningState,

  /// ExecutionV2 specification
  final pulumi.Input<dynamic>? specification,

  /// Status of ExecutionV2
  required final pulumi.Input<ExecutionV2StatusResponse> status,

  /// Workflow version of ExecutionV2
  final pulumi.Input<String?>? workflowVersionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'provisioningState': provisioningState,
      'specification': ?specification,
      'status':
          pulumi.Input.mapInputValue<
            ExecutionV2StatusResponse,
            Map<String, dynamic>
          >(status, (value) => value.toMap()),
      'workflowVersionId': ?workflowVersionId,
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
        ExecutionV2StatusResponse.fromMap,
      ),
      workflowVersionId: pulumi.decodeOptionalInput(
        map['workflowVersionId'],
        pulumi.decodeString,
      ),
    );
  }
}
