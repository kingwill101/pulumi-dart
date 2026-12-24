// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'csv_response.dart';

/// Definition of InputFormatOptions
class const InputFormatOptionsResponse({
  /// The options for imported source files in CSV format. The values are Delimiter and HeaderList. The options for imported source files in CSV format. The values are Delimiter and HeaderList.
  final pulumi.Input<CsvResponse?>? csv,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csv':
          ?pulumi.Input.mapOptionalInputValue<
            CsvResponse,
            Map<String, dynamic>
          >(csv, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csv: pulumi.decodeOptionalObjectInput(map['csv'], CsvResponse.fromMap),
    );
  }
}
