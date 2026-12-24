// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalyticsApplicationReferenceDataSourcesSchemaRecordFormatMappingParametersCsv({
  required final pulumi.Input<String> recordColumnDelimiter,
  required final pulumi.Input<String> recordRowDelimiter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'recordColumnDelimiter': recordColumnDelimiter,
      'recordRowDelimiter': recordRowDelimiter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      recordColumnDelimiter: pulumi.decodeInput(
        map['recordColumnDelimiter'],
        pulumi.decodeString,
      ),
      recordRowDelimiter: pulumi.decodeInput(
        map['recordRowDelimiter'],
        pulumi.decodeString,
      ),
    );
  }
}
