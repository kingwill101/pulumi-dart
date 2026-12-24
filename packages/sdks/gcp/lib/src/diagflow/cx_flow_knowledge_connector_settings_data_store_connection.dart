// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxFlowKnowledgeConnectorSettingsDataStoreConnection({
  /// The full name of the referenced data store. Formats: projects/{project}/locations/{location}/collections/{collection}/dataStores/{dataStore} projects/{project}/locations/{location}/dataStores/{dataStore}
  final pulumi.Input<String?>? dataStore,

  /// The type of the connected data store.
  /// * PUBLIC_WEB: A data store that contains public web content.
  /// * UNSTRUCTURED: A data store that contains unstructured private data.
  /// * STRUCTURED: A data store that contains structured data (for example FAQ).
  /// Possible values are: `PUBLIC_WEB`, `UNSTRUCTURED`, `STRUCTURED`.
  final pulumi.Input<String?>? dataStoreType,

  /// The document processing mode for the data store connection. Should only be set for PUBLIC_WEB and UNSTRUCTURED data stores. If not set it is considered as DOCUMENTS, as this is the legacy mode.
  /// * DOCUMENTS: Documents are processed as documents.
  /// * CHUNKS: Documents are converted to chunks.
  /// Possible values are: `DOCUMENTS`, `CHUNKS`.
  final pulumi.Input<String?>? documentProcessingMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataStore': ?dataStore,
      'dataStoreType': ?dataStoreType,
      'documentProcessingMode': ?documentProcessingMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataStore: pulumi.decodeOptionalInput(
        map['dataStore'],
        pulumi.decodeString,
      ),
      dataStoreType: pulumi.decodeOptionalInput(
        map['dataStoreType'],
        pulumi.decodeString,
      ),
      documentProcessingMode: pulumi.decodeOptionalInput(
        map['documentProcessingMode'],
        pulumi.decodeString,
      ),
    );
  }
}
