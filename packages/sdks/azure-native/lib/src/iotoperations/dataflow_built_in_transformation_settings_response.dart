// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataflow_built_in_transformation_dataset_response.dart';
import 'dataflow_built_in_transformation_filter_response.dart';
import 'dataflow_built_in_transformation_map_response.dart';

/// Dataflow BuiltIn Transformation properties
class DataflowBuiltInTransformationSettingsResponse {
  /// Enrich data from Broker State Store. Dataset references a key in Broker State Store.
  final pulumi.Input<List<DataflowBuiltInTransformationDatasetResponse>?>?
  datasets;

  /// Filters input record or datapoints based on condition.
  final pulumi.Input<List<DataflowBuiltInTransformationFilterResponse>?>?
  filter;

  /// Maps input to output message.
  final pulumi.Input<List<DataflowBuiltInTransformationMapResponse>?>? map;

  /// Reference to the schema that describes the output of the transformation.
  final pulumi.Input<String?>? schemaRef;

  /// Serialization format. Optional; defaults to JSON. Allowed value JSON Schema/draft-7, Parquet. Default: Json
  final pulumi.Input<String?>? serializationFormat;

  /// Creates a new [DataflowBuiltInTransformationSettingsResponse].
  /// [datasets] Enrich data from Broker State Store. Dataset references a key in Broker State Store.
  /// [filter] Filters input record or datapoints based on condition.
  /// [map] Maps input to output message.
  /// [schemaRef] Reference to the schema that describes the output of the transformation.
  /// [serializationFormat] Serialization format. Optional; defaults to JSON. Allowed value JSON Schema/draft-7, Parquet. Default: Json
  new({
    this.datasets,
    this.filter,
    this.map,
    this.schemaRef,
    pulumi.Input<String?>? serializationFormat,
  }) : serializationFormat =
           serializationFormat ?? pulumi.Input.fromValue('Json');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'datasets':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataflowBuiltInTransformationDatasetResponse>,
            List<Map<String, dynamic>>
          >(
            datasets,
            (value) =>
                pulumi.Input.encodeList<
                  DataflowBuiltInTransformationDatasetResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'filter':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataflowBuiltInTransformationFilterResponse>,
            List<Map<String, dynamic>>
          >(
            filter,
            (value) =>
                pulumi.Input.encodeList<
                  DataflowBuiltInTransformationFilterResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'map':
          ?pulumi.Input.mapOptionalInputValue<
            List<DataflowBuiltInTransformationMapResponse>,
            List<Map<String, dynamic>>
          >(
            map,
            (value) =>
                pulumi.Input.encodeList<
                  DataflowBuiltInTransformationMapResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schemaRef': ?schemaRef,
      'serializationFormat': ?serializationFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      datasets: pulumi.decodeOptionalInput(
        map['datasets'],
        (value) => pulumi.decodeObjectList(
          value,
          DataflowBuiltInTransformationDatasetResponse.fromMap,
        ),
      ),
      filter: pulumi.decodeOptionalInput(
        map['filter'],
        (value) => pulumi.decodeObjectList(
          value,
          DataflowBuiltInTransformationFilterResponse.fromMap,
        ),
      ),
      map: pulumi.decodeOptionalInput(
        map['map'],
        (value) => pulumi.decodeObjectList(
          value,
          DataflowBuiltInTransformationMapResponse.fromMap,
        ),
      ),
      schemaRef: pulumi.decodeOptionalInput(
        map['schemaRef'],
        pulumi.decodeString,
      ),
      serializationFormat: pulumi.decodeOptionalInput(
        map['serializationFormat'],
        pulumi.decodeString,
      ),
    );
  }
}
