// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_built_in_transformation_settings.dart';
import 'dataflow_destination_operation_settings.dart';
import 'dataflow_source_operation_settings.dart';

/// Dataflow Operation properties. NOTE - One only method is allowed to be used for one entry.
class const DataflowOperation({
  /// Built In Transformation configuration.
  final pulumi.Input<DataflowBuiltInTransformationSettings?>?
  builtInTransformationSettings,

  /// Destination configuration.
  final pulumi.Input<DataflowDestinationOperationSettings?>?
  destinationSettings,

  /// Optional user provided name of the transformation.
  final pulumi.Input<String?>? name,

  /// Type of operation.
  required final pulumi.Input<dynamic> operationType,

  /// Source configuration.
  final pulumi.Input<DataflowSourceOperationSettings?>? sourceSettings,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'builtInTransformationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowBuiltInTransformationSettings,
            Map<String, dynamic>
          >(builtInTransformationSettings, (value) => value.toMap()),
      'destinationSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowDestinationOperationSettings,
            Map<String, dynamic>
          >(destinationSettings, (value) => value.toMap()),
      'name': ?name,
      'operationType': operationType,
      'sourceSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DataflowSourceOperationSettings,
            Map<String, dynamic>
          >(sourceSettings, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      builtInTransformationSettings: pulumi.decodeOptionalObjectInput(
        map['builtInTransformationSettings'],
        DataflowBuiltInTransformationSettings.fromMap,
      ),
      destinationSettings: pulumi.decodeOptionalObjectInput(
        map['destinationSettings'],
        DataflowDestinationOperationSettings.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      operationType: pulumi.decodeInput(map['operationType'], (value) => value),
      sourceSettings: pulumi.decodeOptionalObjectInput(
        map['sourceSettings'],
        DataflowSourceOperationSettings.fromMap,
      ),
    );
  }
}
