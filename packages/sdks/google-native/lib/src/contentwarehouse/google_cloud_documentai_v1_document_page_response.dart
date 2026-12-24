// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_block_response.dart';
import 'google_cloud_documentai_v1_document_page_detected_barcode_response.dart';
import 'google_cloud_documentai_v1_document_page_detected_language_response.dart';
import 'google_cloud_documentai_v1_document_page_dimension_response.dart';
import 'google_cloud_documentai_v1_document_page_form_field_response.dart';
import 'google_cloud_documentai_v1_document_page_image_quality_scores_response.dart';
import 'google_cloud_documentai_v1_document_page_image_response.dart';
import 'google_cloud_documentai_v1_document_page_layout_response.dart';
import 'google_cloud_documentai_v1_document_page_line_response.dart';
import 'google_cloud_documentai_v1_document_page_matrix_response.dart';
import 'google_cloud_documentai_v1_document_page_paragraph_response.dart';
import 'google_cloud_documentai_v1_document_page_symbol_response.dart';
import 'google_cloud_documentai_v1_document_page_table_response.dart';
import 'google_cloud_documentai_v1_document_page_token_response.dart';
import 'google_cloud_documentai_v1_document_page_visual_element_response.dart';
import 'google_cloud_documentai_v1_document_provenance_response.dart';

/// A page in a Document.
class const GoogleCloudDocumentaiV1DocumentPageResponse({
  /// A list of visually detected text blocks on the page. A block has a set of lines (collected into paragraphs) that have a common line-spacing and orientation.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageBlockResponse>
  >
  blocks,

  /// A list of detected barcodes.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedBarcodeResponse>
  >
  detectedBarcodes,

  /// A list of detected languages together with confidence.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse>
  >
  detectedLanguages,

  /// Physical dimension of the page.
  required final pulumi.Input<
    GoogleCloudDocumentaiV1DocumentPageDimensionResponse
  >
  dimension,

  /// A list of visually detected form fields on the page.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageFormFieldResponse>
  >
  formFields,

  /// Rendered image for this page. This image is preprocessed to remove any skew, rotation, and distortions such that the annotation bounding boxes can be upright and axis-aligned.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageImageResponse>
  image,

  /// Image quality scores.
  required final pulumi.Input<
    GoogleCloudDocumentaiV1DocumentPageImageQualityScoresResponse
  >
  imageQualityScores,

  /// Layout for the page.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayoutResponse>
  layout,

  /// A list of visually detected text lines on the page. A collection of tokens that a human would perceive as a line.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageLineResponse>
  >
  lines,

  /// 1-based index for current Page in a parent Document. Useful when a page is taken out of a Document for individual processing.
  required final pulumi.Input<int> pageNumber,

  /// A list of visually detected text paragraphs on the page. A collection of lines that a human would perceive as a paragraph.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageParagraphResponse>
  >
  paragraphs,

  /// The history of this page.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentProvenanceResponse>
  provenance,

  /// A list of visually detected symbols on the page.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageSymbolResponse>
  >
  symbols,

  /// A list of visually detected tables on the page.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageTableResponse>
  >
  tables,

  /// A list of visually detected tokens on the page.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageTokenResponse>
  >
  tokens,

  /// Transformation matrices that were applied to the original document image to produce Page.image.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageMatrixResponse>
  >
  transforms,

  /// A list of detected non-text visual elements e.g. checkbox, signature etc. on the page.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageVisualElementResponse>
  >
  visualElements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blocks':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageBlockResponse>,
            List<Map<String, dynamic>>
          >(
            blocks,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageBlockResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'detectedBarcodes':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageDetectedBarcodeResponse>,
            List<Map<String, dynamic>>
          >(
            detectedBarcodes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageDetectedBarcodeResponse,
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
      'dimension':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentPageDimensionResponse,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'formFields':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageFormFieldResponse>,
            List<Map<String, dynamic>>
          >(
            formFields,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageFormFieldResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentPageImageResponse,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'imageQualityScores':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentPageImageQualityScoresResponse,
            Map<String, dynamic>
          >(imageQualityScores, (value) => value.toMap()),
      'layout':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentPageLayoutResponse,
            Map<String, dynamic>
          >(layout, (value) => value.toMap()),
      'lines':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageLineResponse>,
            List<Map<String, dynamic>>
          >(
            lines,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageLineResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pageNumber': pageNumber,
      'paragraphs':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageParagraphResponse>,
            List<Map<String, dynamic>>
          >(
            paragraphs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageParagraphResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provenance':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentProvenanceResponse,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'symbols':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageSymbolResponse>,
            List<Map<String, dynamic>>
          >(
            symbols,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageSymbolResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tables':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageTableResponse>,
            List<Map<String, dynamic>>
          >(
            tables,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageTableResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tokens':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageTokenResponse>,
            List<Map<String, dynamic>>
          >(
            tokens,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageTokenResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transforms':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageMatrixResponse>,
            List<Map<String, dynamic>>
          >(
            transforms,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageMatrixResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'visualElements':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageVisualElementResponse>,
            List<Map<String, dynamic>>
          >(
            visualElements,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageVisualElementResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blocks: pulumi.decodeInput(
        map['blocks'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageBlockResponse.fromMap,
        ),
      ),
      detectedBarcodes: pulumi.decodeInput(
        map['detectedBarcodes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageDetectedBarcodeResponse.fromMap,
        ),
      ),
      detectedLanguages: pulumi.decodeInput(
        map['detectedLanguages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageDetectedLanguageResponse.fromMap,
        ),
      ),
      dimension: pulumi.decodeObjectInput(
        map['dimension'],
        GoogleCloudDocumentaiV1DocumentPageDimensionResponse.fromMap,
      ),
      formFields: pulumi.decodeInput(
        map['formFields'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageFormFieldResponse.fromMap,
        ),
      ),
      image: pulumi.decodeObjectInput(
        map['image'],
        GoogleCloudDocumentaiV1DocumentPageImageResponse.fromMap,
      ),
      imageQualityScores: pulumi.decodeObjectInput(
        map['imageQualityScores'],
        GoogleCloudDocumentaiV1DocumentPageImageQualityScoresResponse.fromMap,
      ),
      layout: pulumi.decodeObjectInput(
        map['layout'],
        GoogleCloudDocumentaiV1DocumentPageLayoutResponse.fromMap,
      ),
      lines: pulumi.decodeInput(
        map['lines'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageLineResponse.fromMap,
        ),
      ),
      pageNumber: pulumi.decodeInput(map['pageNumber'], pulumi.decodeInt),
      paragraphs: pulumi.decodeInput(
        map['paragraphs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageParagraphResponse.fromMap,
        ),
      ),
      provenance: pulumi.decodeObjectInput(
        map['provenance'],
        GoogleCloudDocumentaiV1DocumentProvenanceResponse.fromMap,
      ),
      symbols: pulumi.decodeInput(
        map['symbols'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageSymbolResponse.fromMap,
        ),
      ),
      tables: pulumi.decodeInput(
        map['tables'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageTableResponse.fromMap,
        ),
      ),
      tokens: pulumi.decodeInput(
        map['tokens'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageTokenResponse.fromMap,
        ),
      ),
      transforms: pulumi.decodeInput(
        map['transforms'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageMatrixResponse.fromMap,
        ),
      ),
      visualElements: pulumi.decodeInput(
        map['visualElements'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageVisualElementResponse.fromMap,
        ),
      ),
    );
  }
}
