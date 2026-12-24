// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_store_document_processing_config_chunking_config_layout_based_chunking_config.dart';

class const GetDataStoreDocumentProcessingConfigChunkingConfig({
  /// Configuration for the layout based chunking.
  required final pulumi.Input<
    List<
      GetDataStoreDocumentProcessingConfigChunkingConfigLayoutBasedChunkingConfig
    >
  >
  layoutBasedChunkingConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'layoutBasedChunkingConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetDataStoreDocumentProcessingConfigChunkingConfigLayoutBasedChunkingConfig
            >,
            List<Map<String, dynamic>>
          >(
            layoutBasedChunkingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataStoreDocumentProcessingConfigChunkingConfigLayoutBasedChunkingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      layoutBasedChunkingConfigs: pulumi.decodeInput(
        map['layoutBasedChunkingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataStoreDocumentProcessingConfigChunkingConfigLayoutBasedChunkingConfig
              .fromMap,
        ),
      ),
    );
  }
}
