// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_detected_language.dart';
import 'google_cloud_documentai_v1_document_page_layout.dart';
import 'google_cloud_documentai_v1_document_provenance.dart';

/// A collection of tokens that a human would perceive as a line. Does not cross column boundaries, can be horizontal, vertical, etc.
class const GoogleCloudDocumentaiV1DocumentPageLine({
  /// A list of detected languages together with confidence.
  final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguage>?
  >?
  detectedLanguages,

  /// Layout for Line.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayout?>? layout,

  /// The history of this annotation.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentProvenance?>? provenance,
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
      'provenance':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentProvenance,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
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
      provenance: pulumi.decodeOptionalObjectInput(
        map['provenance'],
        GoogleCloudDocumentaiV1DocumentProvenance.fromMap,
      ),
    );
  }
}
