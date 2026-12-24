// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Dataflow Source Operation properties
class DataflowSourceOperationSettingsResponse {
  /// Reference to the resource in Azure Device Registry where the data in the endpoint originates from.
  final pulumi.Input<String?>? assetRef;

  /// List of source locations. Can be Broker or Kafka topics. Supports wildcards # and +.
  final pulumi.Input<List<String>> dataSources;

  /// Reference to the Dataflow Endpoint resource. Can only be of Broker and Kafka type.
  final pulumi.Input<String> endpointRef;

  /// Schema CR reference. Data will be deserialized according to the schema, and dropped if it doesn't match.
  final pulumi.Input<String?>? schemaRef;

  /// Content is a JSON Schema. Allowed: JSON Schema/draft-7.
  final pulumi.Input<String?>? serializationFormat;

  /// Creates a new [DataflowSourceOperationSettingsResponse].
  /// [assetRef] Reference to the resource in Azure Device Registry where the data in the endpoint originates from.
  /// [dataSources] List of source locations. Can be Broker or Kafka topics. Supports wildcards # and +.
  /// [endpointRef] Reference to the Dataflow Endpoint resource. Can only be of Broker and Kafka type.
  /// [schemaRef] Schema CR reference. Data will be deserialized according to the schema, and dropped if it doesn't match.
  /// [serializationFormat] Content is a JSON Schema. Allowed: JSON Schema/draft-7.
  new({
    this.assetRef,
    required this.dataSources,
    required this.endpointRef,
    this.schemaRef,
    pulumi.Input<String?>? serializationFormat,
  }) : serializationFormat =
           serializationFormat ?? pulumi.Input.fromValue('Json');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'assetRef': ?assetRef,
      'dataSources': dataSources,
      'endpointRef': endpointRef,
      'schemaRef': ?schemaRef,
      'serializationFormat': ?serializationFormat,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      assetRef: pulumi.decodeOptionalInput(
        map['assetRef'],
        pulumi.decodeString,
      ),
      dataSources: pulumi.decodeInput(
        map['dataSources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      endpointRef: pulumi.decodeInput(map['endpointRef'], pulumi.decodeString),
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
