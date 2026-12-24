// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tool_data_store_tool_engine_source_data_store_source_data_store_connector_config.dart';

class const ToolDataStoreToolEngineSourceDataStoreSourceDataStore({
  /// (Output)
  /// The connector config for the data store connection.
  /// Structure is documented below.
  final pulumi.Input<
    List<ToolDataStoreToolEngineSourceDataStoreSourceDataStoreConnectorConfig>?
  >?
  connectorConfigs,

  /// (Output)
  /// Timestamp when the data store was created.
  final pulumi.Input<String?>? createTime,

  /// (Output)
  /// The display name of the data store.
  final pulumi.Input<String?>? displayName,

  /// (Output)
  /// The document processing mode for the data store connection.
  /// Only set for PUBLIC_WEB and UNSTRUCTURED data stores.
  /// Possible values:
  /// DOCUMENTS
  /// CHUNKS
  final pulumi.Input<String?>? documentProcessingMode,

  /// Full resource name of the DataStore.
  /// Format:
  /// `projects/{project}/locations/{location}/collections/{collection}/dataStores/{dataStore}`
  required final pulumi.Input<String> name,

  /// (Output)
  /// The type of the data store. This field is readonly and populated by the
  /// server.
  /// Possible values:
  /// PUBLIC_WEB
  /// UNSTRUCTURED
  /// FAQ
  /// CONNECTOR
  ///
  ///
  /// &lt;a name="nestedDataStoreToolEngineSourceDataStoreSourcesDataStoreConnectorConfig"&gt;&lt;/a&gt;The `connectorConfig` block contains:
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectorConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ToolDataStoreToolEngineSourceDataStoreSourceDataStoreConnectorConfig
            >,
            List<Map<String, dynamic>>
          >(
            connectorConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  ToolDataStoreToolEngineSourceDataStoreSourceDataStoreConnectorConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'createTime': ?createTime,
      'displayName': ?displayName,
      'documentProcessingMode': ?documentProcessingMode,
      'name': name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectorConfigs: pulumi.decodeOptionalInput(
        map['connectorConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          ToolDataStoreToolEngineSourceDataStoreSourceDataStoreConnectorConfig
              .fromMap,
        ),
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      documentProcessingMode: pulumi.decodeOptionalInput(
        map['documentProcessingMode'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
