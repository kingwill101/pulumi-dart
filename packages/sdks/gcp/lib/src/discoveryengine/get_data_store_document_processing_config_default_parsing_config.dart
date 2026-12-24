// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_data_store_document_processing_config_default_parsing_config_layout_parsing_config.dart';
import 'get_data_store_document_processing_config_default_parsing_config_ocr_parsing_config.dart';

class const GetDataStoreDocumentProcessingConfigDefaultParsingConfig({
  /// Configurations applied to digital parser.
  required final pulumi.Input<List<Map<String, dynamic>>> digitalParsingConfigs,

  /// Configurations applied to layout parser.
  required final pulumi.Input<
    List<
      GetDataStoreDocumentProcessingConfigDefaultParsingConfigLayoutParsingConfig
    >
  >
  layoutParsingConfigs,

  /// Configurations applied to OCR parser. Currently it only applies to PDFs.
  required final pulumi.Input<
    List<
      GetDataStoreDocumentProcessingConfigDefaultParsingConfigOcrParsingConfig
    >
  >
  ocrParsingConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'digitalParsingConfigs': digitalParsingConfigs,
      'layoutParsingConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetDataStoreDocumentProcessingConfigDefaultParsingConfigLayoutParsingConfig
            >,
            List<Map<String, dynamic>>
          >(
            layoutParsingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataStoreDocumentProcessingConfigDefaultParsingConfigLayoutParsingConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ocrParsingConfigs':
          pulumi.Input.mapInputValue<
            List<
              GetDataStoreDocumentProcessingConfigDefaultParsingConfigOcrParsingConfig
            >,
            List<Map<String, dynamic>>
          >(
            ocrParsingConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDataStoreDocumentProcessingConfigDefaultParsingConfigOcrParsingConfig,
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
      layoutParsingConfigs: pulumi.decodeInput(
        map['layoutParsingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataStoreDocumentProcessingConfigDefaultParsingConfigLayoutParsingConfig
              .fromMap,
        ),
      ),
      ocrParsingConfigs: pulumi.decodeInput(
        map['ocrParsingConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDataStoreDocumentProcessingConfigDefaultParsingConfigOcrParsingConfig
              .fromMap,
        ),
      ),
    );
  }
}
