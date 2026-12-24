// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_integration_runtime_error_response.dart';
import 'managed_integration_runtime_node_response.dart';
import 'managed_integration_runtime_operation_result_response.dart';

/// Managed integration runtime status.
class const ManagedIntegrationRuntimeStatusResponse({
  /// The time at which the integration runtime was created, in ISO8601 format.
  required final pulumi.Input<String> createTime,

  /// The data factory name which the integration runtime belong to.
  required final pulumi.Input<String> dataFactoryName,

  /// The last operation result that occurred on this integration runtime.
  required final pulumi.Input<ManagedIntegrationRuntimeOperationResultResponse>
  lastOperation,

  /// The list of nodes for managed integration runtime.
  required final pulumi.Input<List<ManagedIntegrationRuntimeNodeResponse>>
  nodes,

  /// The errors that occurred on this integration runtime.
  required final pulumi.Input<List<ManagedIntegrationRuntimeErrorResponse>>
  otherErrors,

  /// The state of integration runtime.
  required final pulumi.Input<String> state,

  /// The type of integration runtime.
  /// Expected value is 'Managed'.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createTime': createTime,
      'dataFactoryName': dataFactoryName,
      'lastOperation':
          pulumi.Input.mapInputValue<
            ManagedIntegrationRuntimeOperationResultResponse,
            Map<String, dynamic>
          >(lastOperation, (value) => value.toMap()),
      'nodes':
          pulumi.Input.mapInputValue<
            List<ManagedIntegrationRuntimeNodeResponse>,
            List<Map<String, dynamic>>
          >(
            nodes,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedIntegrationRuntimeNodeResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'otherErrors':
          pulumi.Input.mapInputValue<
            List<ManagedIntegrationRuntimeErrorResponse>,
            List<Map<String, dynamic>>
          >(
            otherErrors,
            (value) =>
                pulumi.Input.encodeList<
                  ManagedIntegrationRuntimeErrorResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'state': state,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createTime: pulumi.decodeInput(map['createTime'], pulumi.decodeString),
      dataFactoryName: pulumi.decodeInput(
        map['dataFactoryName'],
        pulumi.decodeString,
      ),
      lastOperation: pulumi.decodeObjectInput(
        map['lastOperation'],
        ManagedIntegrationRuntimeOperationResultResponse.fromMap,
      ),
      nodes: pulumi.decodeInput(
        map['nodes'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedIntegrationRuntimeNodeResponse.fromMap,
        ),
      ),
      otherErrors: pulumi.decodeInput(
        map['otherErrors'],
        (value) => pulumi.decodeObjectList(
          value,
          ManagedIntegrationRuntimeErrorResponse.fromMap,
        ),
      ),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
