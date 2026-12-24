// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_barcode.dart';
import 'google_cloud_documentai_v1_document_page_layout.dart';

/// A detected barcode.
class const GoogleCloudDocumentaiV1DocumentPageDetectedBarcode({
  /// Detailed barcode information of the DetectedBarcode.
  final pulumi.Input<GoogleCloudDocumentaiV1Barcode?>? barcode,

  /// Layout for DetectedBarcode.
  final pulumi.Input<GoogleCloudDocumentaiV1DocumentPageLayout?>? layout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'barcode':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1Barcode,
            Map<String, dynamic>
          >(barcode, (value) => value.toMap()),
      'layout':
          ?pulumi.Input.mapOptionalInputValue<
            GoogleCloudDocumentaiV1DocumentPageLayout,
            Map<String, dynamic>
          >(layout, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      barcode: pulumi.decodeOptionalObjectInput(
        map['barcode'],
        GoogleCloudDocumentaiV1Barcode.fromMap,
      ),
      layout: pulumi.decodeOptionalObjectInput(
        map['layout'],
        GoogleCloudDocumentaiV1DocumentPageLayout.fromMap,
      ),
    );
  }
}
