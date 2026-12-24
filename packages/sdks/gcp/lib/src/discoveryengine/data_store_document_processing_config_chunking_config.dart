// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_store_document_processing_config_chunking_config_layout_based_chunking_config.dart';

class const DataStoreDocumentProcessingConfigChunkingConfig({
  /// Configuration for the layout based chunking.
  /// Structure is documented below.
  final pulumi.Input<
    DataStoreDocumentProcessingConfigChunkingConfigLayoutBasedChunkingConfig?
  >?
  layoutBasedChunkingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'layoutBasedChunkingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataStoreDocumentProcessingConfigChunkingConfigLayoutBasedChunkingConfig,
            Map<String, dynamic>
          >(layoutBasedChunkingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      layoutBasedChunkingConfig: pulumi.decodeOptionalObjectInput(
        map['layoutBasedChunkingConfig'],
        DataStoreDocumentProcessingConfigChunkingConfigLayoutBasedChunkingConfig
            .fromMap,
      ),
    );
  }
}
