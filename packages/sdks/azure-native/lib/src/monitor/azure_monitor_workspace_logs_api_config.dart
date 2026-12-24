// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_map.dart';

/// Azure Monitor Workspace Logs Api configurations.
class const AzureMonitorWorkspaceLogsApiConfig({
  /// Data collection endpoint ingestion url.
  required final pulumi.Input<String> dataCollectionEndpointUrl,

  /// Data Collection Rule (DCR) immutable id.
  required final pulumi.Input<String> dataCollectionRule,

  /// The schema mapping for incoming data.
  required final pulumi.Input<SchemaMap> schema,

  /// Stream name in destination. Azure Monitor stream is related to the destination table.
  required final pulumi.Input<String> stream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectionEndpointUrl': dataCollectionEndpointUrl,
      'dataCollectionRule': dataCollectionRule,
      'schema': pulumi.Input.mapInputValue<SchemaMap, Map<String, dynamic>>(
        schema,
        (value) => value.toMap(),
      ),
      'stream': stream,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataCollectionEndpointUrl: pulumi.decodeInput(
        map['dataCollectionEndpointUrl'],
        pulumi.decodeString,
      ),
      dataCollectionRule: pulumi.decodeInput(
        map['dataCollectionRule'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeObjectInput(map['schema'], SchemaMap.fromMap),
      stream: pulumi.decodeInput(map['stream'], pulumi.decodeString),
    );
  }
}
