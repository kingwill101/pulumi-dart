// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'table_import_table_input_format_options_csv.dart';

class const TableImportTableInputFormatOptions({
  /// This block contains the processing options for the CSV file being imported:
  final pulumi.Input<TableImportTableInputFormatOptionsCsv?>? csv,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csv':
          ?pulumi.Input.mapOptionalInputValue<
            TableImportTableInputFormatOptionsCsv,
            Map<String, dynamic>
          >(csv, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csv: pulumi.decodeOptionalObjectInput(
        map['csv'],
        TableImportTableInputFormatOptionsCsv.fromMap,
      ),
    );
  }
}
