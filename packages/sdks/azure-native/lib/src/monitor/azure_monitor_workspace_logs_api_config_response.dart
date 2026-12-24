// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_map_response.dart';

/// Azure Monitor Workspace Logs Api configurations.
class const AzureMonitorWorkspaceLogsApiConfigResponse({
  /// Data collection endpoint ingestion url.
  required final pulumi.Input<String> dataCollectionEndpointUrl,

  /// Data Collection Rule (DCR) immutable id.
  required final pulumi.Input<String> dataCollectionRule,

  /// The schema mapping for incoming data.
  required final pulumi.Input<SchemaMapResponse> schema,

  /// Stream name in destination. Azure Monitor stream is related to the destination table.
  required final pulumi.Input<String> stream,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataCollectionEndpointUrl': dataCollectionEndpointUrl,
      'dataCollectionRule': dataCollectionRule,
      'schema':
          pulumi.Input.mapInputValue<SchemaMapResponse, Map<String, dynamic>>(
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
      schema: pulumi.decodeObjectInput(
        map['schema'],
        SchemaMapResponse.fromMap,
      ),
      stream: pulumi.decodeInput(map['stream'], pulumi.decodeString),
    );
  }
}
