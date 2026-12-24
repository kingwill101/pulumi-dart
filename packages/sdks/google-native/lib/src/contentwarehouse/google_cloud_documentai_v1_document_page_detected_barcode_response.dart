// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_barcode_response.dart';
import 'google_cloud_documentai_v1_document_page_layout_response.dart';

/// A detected barcode.
class const GoogleCloudDocumentaiV1DocumentPageDetectedBarcodeResponse({
  /// Detailed barcode information of the DetectedBarcode.
  required final pulumi.Input<GoogleCloudDocumentaiV1BarcodeResponse> barcode,

  /// Layout for DetectedBarcode.
  required final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayoutResponse>
  layout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'barcode':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1BarcodeResponse,
            Map<String, dynamic>
          >(barcode, (value) => value.toMap()),
      'layout':
          pulumi.Input.mapInputValue<
            GoogleCloudDocumentaiV1DocumentPageLayoutResponse,
            Map<String, dynamic>
          >(layout, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      barcode: pulumi.decodeObjectInput(
        map['barcode'],
        GoogleCloudDocumentaiV1BarcodeResponse.fromMap,
      ),
      layout: pulumi.decodeObjectInput(
        map['layout'],
        GoogleCloudDocumentaiV1DocumentPageLayoutResponse.fromMap,
      ),
    );
  }
}
