// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_table_table_cell_response.dart';

/// A row of table cells.
class const GoogleCloudDocumentaiV1DocumentPageTableTableRowResponse({
  /// Cells that make up this row.
  required final pulumi.Input<
    List<GoogleCloudDocumentaiV1DocumentPageTableTableCellResponse>
  >
  cells,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cells':
          pulumi.Input.mapInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageTableTableCellResponse>,
            List<Map<String, dynamic>>
          >(
            cells,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageTableTableCellResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cells: pulumi.decodeInput(
        map['cells'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageTableTableCellResponse.fromMap,
        ),
      ),
    );
  }
}
