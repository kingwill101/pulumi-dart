// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_detected_language.dart';
import 'google_cloud_documentai_v1_document_page_layout.dart';

/// A cell representation inside the table.
class const GoogleCloudDocumentaiV1DocumentPageTableTableCell({
  /// How many columns this cell spans.
  final pulumi.Input<int?>? colSpan,

  /// A list of detected languages together with confidence.
  final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguage>?
  >?
  detectedLanguages,

  /// Layout for TableCell.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayout?>? layout,

  /// How many rows this cell spans.
  final pulumi.Input<int?>? rowSpan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'colSpan': ?colSpan,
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
      'rowSpan': ?rowSpan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      colSpan: pulumi.decodeOptionalInput(map['colSpan'], pulumi.decodeInt),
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
      rowSpan: pulumi.decodeOptionalInput(map['rowSpan'], pulumi.decodeInt),
    );
  }
}
