// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'investigation_execution_response.dart';
import 'run_parameters_response.dart';

/// Properties of the current investigation
class const InvestigationMetadataResponse({
  /// The creation time of the investigation (in UTC)
  required final pulumi.Input<String> createdAt,

  /// The execution details of the investigation
  required final pulumi.Input<InvestigationExecutionResponse> execution,

  /// The unique identifier of the investigation
  required final pulumi.Input<String> id,

  /// The parameters that were used to start the investigation
  required final pulumi.Input<RunParametersResponse> runParameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'execution':
          pulumi.Input.mapInputValue<
            InvestigationExecutionResponse,
            Map<String, dynamic>
          >(execution, (value) => value.toMap()),
      'id': id,
      'runParameters':
          pulumi.Input.mapInputValue<
            RunParametersResponse,
            Map<String, dynamic>
          >(runParameters, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      execution: pulumi.decodeObjectInput(
        map['execution'],
        InvestigationExecutionResponse.fromMap,
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      runParameters: pulumi.decodeObjectInput(
        map['runParameters'],
        RunParametersResponse.fromMap,
      ),
    );
  }
}
