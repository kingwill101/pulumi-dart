// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_documentai_v1_document_page_table_table_cell.dart';

/// A row of table cells.
class const GoogleCloudDocumentaiV1DocumentPageTableTableRow({
  /// Cells that make up this row.
  final pulumi.Input<List<GoogleCloudDocumentaiV1DocumentPageTableTableCell>?>?
  cells,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cells':
          ?pulumi.Input.mapOptionalInputValue<
            List<GoogleCloudDocumentaiV1DocumentPageTableTableCell>,
            List<Map<String, dynamic>>
          >(
            cells,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleCloudDocumentaiV1DocumentPageTableTableCell,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cells: pulumi.decodeOptionalInput(
        map['cells'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleCloudDocumentaiV1DocumentPageTableTableCell.fromMap,
        ),
      ),
    );
  }
}
