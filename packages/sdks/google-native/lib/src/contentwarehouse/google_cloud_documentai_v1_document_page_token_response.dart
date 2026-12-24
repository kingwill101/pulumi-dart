// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_detected_language_response.dart';
import 'google_cloud_documentai_v1_document_page_layout_response.dart';
import 'google_cloud_documentai_v1_document_page_token_detected_break_response.dart';
import 'google_cloud_documentai_v1_document_page_token_style_info_response.dart';
import 'google_cloud_documentai_v1_document_provenance_response.dart';

/// A detected token.
class const GoogleCloudDocumentaiV1DocumentPageTokenResponse({
  /// Detected break at the end of a Token.
  required final pulumi.Input<
    GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreakResponse
  >
  detectedBreak,

  /// A list of detected languages together with confidence.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse>
  >
  detectedLanguages,

  /// Layout for Token.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayoutResponse>
  layout,

  /// The history of this annotation.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentProvenanceResponse>
  provenance,

  /// Text style attributes.
  required final pulumi.Input<
    GoogleCloudDocumentaiV1DocumentPageTokenStyleInfoResponse
  >
  styleInfo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'detectedBreak':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreakResponse,
            Map<String, dynamic>
          >(detectedBreak, (value) => value.toMap()),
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
      'provenance':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentProvenanceResponse,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'styleInfo':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentPageTokenStyleInfoResponse,
            Map<String, dynamic>
          >(styleInfo, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      detectedBreak: pulumi.decodeObjectInput(
        map['detectedBreak'],
        GoogleCloudDocumentaiV1DocumentPageTokenDetectedBreakResponse.fromMap,
      ),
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
      provenance: pulumi.decodeObjectInput(
        map['provenance'],
        GoogleCloudDocumentaiV1DocumentProvenanceResponse.fromMap,
      ),
      styleInfo: pulumi.decodeObjectInput(
        map['styleInfo'],
        GoogleCloudDocumentaiV1DocumentPageTokenStyleInfoResponse.fromMap,
      ),
    );
  }
}
