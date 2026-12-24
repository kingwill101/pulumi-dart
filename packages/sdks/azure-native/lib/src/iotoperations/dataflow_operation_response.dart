// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_built_in_transformation_settings_response.dart';
import 'dataflow_destination_operation_settings_response.dart';
import 'dataflow_source_operation_settings_response.dart';

/// Dataflow Operation properties. NOTE - One only method is allowed to be used for one entry.
class const DataflowOperationResponse({
  /// Built In Transformation configuration.
  final pulumi.Input<DataflowBuiltInTransformationSettingsResponse?>?
  builtInTransformationSettings,

  /// Destination configuration.
  final pulumi.Input<DataflowDestinationOperationSettingsResponse?>?
  destinationSettings,

  /// Optional user provided name of the transformation.
  final pulumi.Input<String?>? name,

  /// Type of operation.
  required final pulumi.Input<String> operationType,

  /// Source configuration.
  final pulumi.Input<DataflowSourceOperationSettingsResponse?>? sourceSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtInTransformationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowBuiltInTransformationSettingsResponse,
            Map<String, dynamic>
          >(builtInTransformationSettings, (value) => value.toMap()),
      'destinationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowDestinationOperationSettingsResponse,
            Map<String, dynamic>
          >(destinationSettings, (value) => value.toMap()),
      'name': ?name,
      'operationType': operationType,
      'sourceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowSourceOperationSettingsResponse,
            Map<String, dynamic>
          >(sourceSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtInTransformationSettings: pulumi.decodeOptionalObjectInput(
        map['builtInTransformationSettings'],
        DataflowBuiltInTransformationSettingsResponse.fromMap,
      ),
      destinationSettings: pulumi.decodeOptionalObjectInput(
        map['destinationSettings'],
        DataflowDestinationOperationSettingsResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operationType: pulumi.decodeInput(
        map['operationType'],
        pulumi.decodeString,
      ),
      sourceSettings: pulumi.decodeOptionalObjectInput(
        map['sourceSettings'],
        DataflowSourceOperationSettingsResponse.fromMap,
      ),
    );
  }
}
