// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_store_document_processing_config_parsing_config_override_layout_parsing_config.dart';
import 'get_data_store_document_processing_config_parsing_config_override_ocr_parsing_config.dart';

class const GetDataStoreDocumentProcessingConfigParsingConfigOverride({
  /// Configurations applied to digital parser.
  required final pulumi.Input<List<Map<String, dynamic>>> digitalParsingConfigs,
  required final pulumi.Input<String> fileType,

  /// Configurations applied to layout parser.
  required final pulumi.Input<
    List<
      GetDataStoreDocumentProcessingConfigParsingConfigOverrideLayoutParsingConfig
    >
  >
  layoutParsingConfigs,

  /// Configurations applied to OCR parser. Currently it only applies to PDFs.
  required final pulumi.Input<
    List<
      GetDataStoreDocumentProcessingConfigParsingConfigOverrideOcrParsingConfig
    >
  >
  ocrParsingConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digitalParsingConfigs': digitalParsingConfigs,
      'fileType': fileType,
      'layoutParsingConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetDataStoreDocumentProcessingConfigParsingConfigOverrideLayoutParsingConfig
            >,
            List<Map<String, dynamic>>
          >(
            layoutParsingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataStoreDocumentProcessingConfigParsingConfigOverrideLayoutParsingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ocrParsingConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetDataStoreDocumentProcessingConfigParsingConfigOverrideOcrParsingConfig
            >,
            List<Map<String, dynamic>>
          >(
            ocrParsingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataStoreDocumentProcessingConfigParsingConfigOverrideOcrParsingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      digitalParsingConfigs: pulumi.decodeInput(
        map['digitalParsingConfigs'],
        (value) => pulumi.decodeList(
          value,
          (value) => (value as Map).cast<String, dynamic>(),
        ),
      ),
      fileType: pulumi.decodeInput(map['fileType'], pulumi.decodeString),
      layoutParsingConfigs: pulumi.decodeInput(
        map['layoutParsingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataStoreDocumentProcessingConfigParsingConfigOverrideLayoutParsingConfig
              .fromMap,
        ),
      ),
      ocrParsingConfigs: pulumi.decodeInput(
        map['ocrParsingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataStoreDocumentProcessingConfigParsingConfigOverrideOcrParsingConfig
              .fromMap,
        ),
      ),
    );
  }
}
