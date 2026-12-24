// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'data_store_document_processing_config_parsing_config_override_layout_parsing_config.dart';
import 'data_store_document_processing_config_parsing_config_override_ocr_parsing_config.dart';

class const DataStoreDocumentProcessingConfigParsingConfigOverride({
  /// Configurations applied to digital parser.
  final pulumi.Input<Map<String, dynamic>?>? digitalParsingConfig,

  /// The identifier for this object. Format specified above.
  required final pulumi.Input<String> fileType,

  /// Configurations applied to layout parser.
  /// Structure is documented below.
  final pulumi.Input<
    DataStoreDocumentProcessingConfigParsingConfigOverrideLayoutParsingConfig?
  >?
  layoutParsingConfig,

  /// Configurations applied to OCR parser. Currently it only applies to PDFs.
  /// Structure is documented below.
  final pulumi.Input<
    DataStoreDocumentProcessingConfigParsingConfigOverrideOcrParsingConfig?
  >?
  ocrParsingConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digitalParsingConfig': ?digitalParsingConfig,
      'fileType': fileType,
      'layoutParsingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataStoreDocumentProcessingConfigParsingConfigOverrideLayoutParsingConfig,
            Map<String, dynamic>
          >(layoutParsingConfig, (value) => value.toMap()),
      'ocrParsingConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DataStoreDocumentProcessingConfigParsingConfigOverrideOcrParsingConfig,
            Map<String, dynamic>
          >(ocrParsingConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digitalParsingConfig: pulumi.decodeOptionalInput(
        map['digitalParsingConfig'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      fileType: pulumi.decodeInput(map['fileType'], pulumi.decodeString),
      layoutParsingConfig: pulumi.decodeOptionalObjectInput(
        map['layoutParsingConfig'],
        DataStoreDocumentProcessingConfigParsingConfigOverrideLayoutParsingConfig
            .fromMap,
      ),
      ocrParsingConfig: pulumi.decodeOptionalObjectInput(
        map['ocrParsingConfig'],
        DataStoreDocumentProcessingConfigParsingConfigOverrideOcrParsingConfig
            .fromMap,
      ),
    );
  }
}
