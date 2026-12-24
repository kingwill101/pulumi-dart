// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_detected_language.dart';
import 'google_cloud_documentai_v1_document_page_layout.dart';

/// A detected symbol.
class const GoogleCloudDocumentaiV1DocumentPageSymbol({
  /// A list of detected languages together with confidence.
  final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguage>?
  >?
  detectedLanguages,

  /// Layout for Symbol.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayout?>? layout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectedLanguages':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguage>,
            List<Map<String, dynamic>>
          >(
            detectedLanguages,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageDetectedLanguage,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'layout':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentPageLayout,
            Map<String, dynamic>
          >(layout, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectedLanguages: pulumi.decodeOptionalInput(
        map['detectedLanguages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageDetectedLanguage.fromMap,
        ),
      ),
      layout: pulumi.decodeOptionalObjectInput(
        map['layout'],
        GoogleCloudDocumentaiV1DocumentPageLayout.fromMap,
      ),
    );
  }
}
