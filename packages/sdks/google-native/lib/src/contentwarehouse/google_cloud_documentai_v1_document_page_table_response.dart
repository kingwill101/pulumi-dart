// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_detected_language_response.dart';
import 'google_cloud_documentai_v1_document_page_layout_response.dart';
import 'google_cloud_documentai_v1_document_page_table_table_row_response.dart';
import 'google_cloud_documentai_v1_document_provenance_response.dart';

/// A table representation similar to HTML table structure.
class const GoogleCloudDocumentaiV1DocumentPageTableResponse({
  /// Body rows of the table.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageTableTableRowResponse>
  >
  bodyRows,

  /// A list of detected languages together with confidence.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse>
  >
  detectedLanguages,

  /// Header rows of the table.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageTableTableRowResponse>
  >
  headerRows,

  /// Layout for Table.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayoutResponse>
  layout,

  /// The history of this table.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentProvenanceResponse>
  provenance,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bodyRows':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageTableTableRowResponse>,
            List<Map<String, dynamic>>
          >(
            bodyRows,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageTableTableRowResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'headerRows':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageTableTableRowResponse>,
            List<Map<String, dynamic>>
          >(
            headerRows,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageTableTableRowResponse,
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bodyRows: pulumi.decodeInput(
        map['bodyRows'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageTableTableRowResponse.fromMap,
        ),
      ),
      detectedLanguages: pulumi.decodeInput(
        map['detectedLanguages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse.fromMap,
        ),
      ),
      headerRows: pulumi.decodeInput(
        map['headerRows'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageTableTableRowResponse.fromMap,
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
    );
  }
}
