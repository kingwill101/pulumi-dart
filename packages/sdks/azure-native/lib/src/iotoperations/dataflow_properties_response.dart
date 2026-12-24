// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_operation_response.dart';

/// Dataflow Resource properties
class DataflowPropertiesResponse {
  /// Mode for Dataflow. Optional; defaults to Enabled.
  final pulumi.Input<String?>? mode;

  /// List of operations including source and destination references as well as transformation.
  final pulumi.Input<List<DataflowOperationResponse>> operations;

  /// The status of the last operation.
  final pulumi.Input<String> provisioningState;

  /// Creates a new [DataflowPropertiesResponse].
  /// [mode] Mode for Dataflow. Optional; defaults to Enabled.
  /// [operations] List of operations including source and destination references as well as transformation.
  /// [provisioningState] The status of the last operation.
  new({
    pulumi.Input<String?>? mode,
    required this.operations,
    required this.provisioningState,
  }) : mode = mode ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?mode,
      'operations':
          pulumi.Input.mapInputValue<
            List<DataflowOperationResponse>,
            List<Map<String, dynamic>>
          >(
            operations,
            (value) =>
                pulumi.Input.encodeList<
                  DataflowOperationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provisioningState': provisioningState,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      operations: pulumi.decodeInput(
        map['operations'],
        (value) =>
            pulumi.decodeObjectList(value, DataflowOperationResponse.fromMap),
      ),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
    );
  }
}
