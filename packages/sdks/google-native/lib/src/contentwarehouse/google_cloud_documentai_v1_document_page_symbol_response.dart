// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_detected_language_response.dart';
import 'google_cloud_documentai_v1_document_page_layout_response.dart';

/// A detected symbol.
class const GoogleCloudDocumentaiV1DocumentPageSymbolResponse({
  /// A list of detected languages together with confidence.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse>
  >
  detectedLanguages,

  /// Layout for Symbol.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayoutResponse>
  layout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectedLanguages':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse>,
            List<Map<String, dynamic>>
          >(
            detectedLanguages,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'layout':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentPageLayoutResponse,
            Map<String, dynamic>
          >(layout, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectedLanguages: pulumi.decodeInput(
        map['detectedLanguages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse.fromMap,
        ),
      ),
      layout: pulumi.decodeObjectInput(
        map['layout'],
        GoogleCloudDocumentaiV1DocumentPageLayoutResponse.fromMap,
      ),
    );
  }
}
