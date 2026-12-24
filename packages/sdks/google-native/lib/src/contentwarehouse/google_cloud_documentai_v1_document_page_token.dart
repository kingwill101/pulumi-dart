// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_detected_language.dart';
import 'google_cloud_documentai_v1_document_page_layout.dart';
import 'google_cloud_documentai_v1_document_page_token_detected_break.dart';
import 'google_cloud_documentai_v1_document_page_token_style_info.dart';
import 'google_cloud_documentai_v1_document_provenance.dart';

/// A detected token.
class const GoogleCloudDocumentaiV1DocumentPageToken({
  /// Detected break at the end of a Token.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreak?>?
  detectedBreak,

  /// A list of detected languages together with confidence.
  final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguage>?
  >?
  detectedLanguages,

  /// Layout for Token.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayout?>? layout,

  /// The history of this annotation.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentProvenance?>? provenance,

  /// Text style attributes.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageTokenStyleInfo?>?
  styleInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectedBreak':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreak,
            Map<String, dynamic>
          >(detectedBreak, (value) => value.toMap()),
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
      'styleInfo':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentPageTokenStyleInfo,
            Map<String, dynamic>
          >(styleInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectedBreak: pulumi.decodeOptionalObjectInput(
        map['detectedBreak'],
        GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreak.fromMap,
      ),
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
      styleInfo: pulumi.decodeOptionalObjectInput(
        map['styleInfo'],
        GoogleCloudDocumentaiV1DocumentPageTokenStyleInfo.fromMap,
      ),
    );
  }
}
