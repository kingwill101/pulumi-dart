// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_block.dart';
import 'google_cloud_documentai_v1_document_page_detected_barcode.dart';
import 'google_cloud_documentai_v1_document_page_detected_language.dart';
import 'google_cloud_documentai_v1_document_page_dimension.dart';
import 'google_cloud_documentai_v1_document_page_form_field.dart';
import 'google_cloud_documentai_v1_document_page_image.dart';
import 'google_cloud_documentai_v1_document_page_image_quality_scores.dart';
import 'google_cloud_documentai_v1_document_page_layout.dart';
import 'google_cloud_documentai_v1_document_page_line.dart';
import 'google_cloud_documentai_v1_document_page_matrix.dart';
import 'google_cloud_documentai_v1_document_page_paragraph.dart';
import 'google_cloud_documentai_v1_document_page_symbol.dart';
import 'google_cloud_documentai_v1_document_page_table.dart';
import 'google_cloud_documentai_v1_document_page_token.dart';
import 'google_cloud_documentai_v1_document_page_visual_element.dart';
import 'google_cloud_documentai_v1_document_provenance.dart';

/// A page in a Document.
class const GoogleCloudDocumentaiV1DocumentPage({
  /// A list of visually detected text blocks on the page. A block has a set of lines (collected into paragraphs) that have a common line-spacing and orientation.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageBlock>?>? blocks,

  /// A list of detected barcodes.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageDetectedBarcode>?>?
  detectedBarcodes,

  /// A list of detected languages together with confidence.
  final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageDetectedLanguage>?
  >?
  detectedLanguages,

  /// Physical dimension of the page.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageDimension?>? dimension,

  /// A list of visually detected form fields on the page.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageFormField>?>?
  formFields,

  /// Rendered image for this page. This image is preprocessed to remove any skew, rotation, and distortions such that the annotation bounding boxes can be upright and axis-aligned.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageImage?>? image,

  /// Image quality scores.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageImageQualityScores?>?
  imageQualityScores,

  /// Layout for the page.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayout?>? layout,

  /// A list of visually detected text lines on the page. A collection of tokens that a human would perceive as a line.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageLine>?>? lines,

  /// 1-based index for current Page in a parent Document. Useful when a page is taken out of a Document for individual processing.
  final pulumi.Input<int?>? pageNumber,

  /// A list of visually detected text paragraphs on the page. A collection of lines that a human would perceive as a paragraph.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageParagraph>?>?
  paragraphs,

  /// The history of this page.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentProvenance?>? provenance,

  /// A list of visually detected symbols on the page.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageSymbol>?>? symbols,

  /// A list of visually detected tables on the page.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageTable>?>? tables,

  /// A list of visually detected tokens on the page.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageToken>?>? tokens,

  /// Transformation matrices that were applied to the original document image to produce Page.image.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageMatrix>?>?
  transforms,

  /// A list of detected non-text visual elements e.g. checkbox, signature etc. on the page.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageVisualElement>?>?
  visualElements,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'blocks':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageBlock>,
            List<Map<String, dynamic>>
          >(
            blocks,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageBlock,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'detectedBarcodes':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageDetectedBarcode>,
            List<Map<String, dynamic>>
          >(
            detectedBarcodes,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageDetectedBarcode,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      'dimension':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentPageDimension,
            Map<String, dynamic>
          >(dimension, (value) => value.toMap()),
      'formFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageFormField>,
            List<Map<String, dynamic>>
          >(
            formFields,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageFormField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'image':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentPageImage,
            Map<String, dynamic>
          >(image, (value) => value.toMap()),
      'imageQualityScores':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentPageImageQualityScores,
            Map<String, dynamic>
          >(imageQualityScores, (value) => value.toMap()),
      'layout':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentPageLayout,
            Map<String, dynamic>
          >(layout, (value) => value.toMap()),
      'lines':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageLine>,
            List<Map<String, dynamic>>
          >(
            lines,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageLine,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'pageNumber': ?pageNumber,
      'paragraphs':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageParagraph>,
            List<Map<String, dynamic>>
          >(
            paragraphs,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageParagraph,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'provenance':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentProvenance,
            Map<String, dynamic>
          >(provenance, (value) => value.toMap()),
      'symbols':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageSymbol>,
            List<Map<String, dynamic>>
          >(
            symbols,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageSymbol,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tables':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageTable>,
            List<Map<String, dynamic>>
          >(
            tables,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageTable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tokens':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageToken>,
            List<Map<String, dynamic>>
          >(
            tokens,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageToken,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'transforms':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageMatrix>,
            List<Map<String, dynamic>>
          >(
            transforms,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageMatrix,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'visualElements':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageVisualElement>,
            List<Map<String, dynamic>>
          >(
            visualElements,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageVisualElement,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      blocks: pulumi.decodeOptionalInput(
        map['blocks'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageBlock.fromMap,
        ),
      ),
      detectedBarcodes: pulumi.decodeOptionalInput(
        map['detectedBarcodes'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageDetectedBarcode.fromMap,
        ),
      ),
      detectedLanguages: pulumi.decodeOptionalInput(
        map['detectedLanguages'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageDetectedLanguage.fromMap,
        ),
      ),
      dimension: pulumi.decodeOptionalObjectInput(
        map['dimension'],
        GoogleCloudDocumentaiV1DocumentPageDimension.fromMap,
      ),
      formFields: pulumi.decodeOptionalInput(
        map['formFields'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageFormField.fromMap,
        ),
      ),
      image: pulumi.decodeOptionalObjectInput(
        map['image'],
        GoogleCloudDocumentaiV1DocumentPageImage.fromMap,
      ),
      imageQualityScores: pulumi.decodeOptionalObjectInput(
        map['imageQualityScores'],
        GoogleCloudDocumentaiV1DocumentPageImageQualityScores.fromMap,
      ),
      layout: pulumi.decodeOptionalObjectInput(
        map['layout'],
        GoogleCloudDocumentaiV1DocumentPageLayout.fromMap,
      ),
      lines: pulumi.decodeOptionalInput(
        map['lines'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageLine.fromMap,
        ),
      ),
      pageNumber: pulumi.decodeOptionalInput(
        map['pageNumber'],
        pulumi.decodeInt,
      ),
      paragraphs: pulumi.decodeOptionalInput(
        map['paragraphs'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageParagraph.fromMap,
        ),
      ),
      provenance: pulumi.decodeOptionalObjectInput(
        map['provenance'],
        GoogleCloudDocumentaiV1DocumentProvenance.fromMap,
      ),
      symbols: pulumi.decodeOptionalInput(
        map['symbols'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageSymbol.fromMap,
        ),
      ),
      tables: pulumi.decodeOptionalInput(
        map['tables'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageTable.fromMap,
        ),
      ),
      tokens: pulumi.decodeOptionalInput(
        map['tokens'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageToken.fromMap,
        ),
      ),
      transforms: pulumi.decodeOptionalInput(
        map['transforms'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageMatrix.fromMap,
        ),
      ),
      visualElements: pulumi.decodeOptionalInput(
        map['visualElements'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageVisualElement.fromMap,
        ),
      ),
    );
  }
}
