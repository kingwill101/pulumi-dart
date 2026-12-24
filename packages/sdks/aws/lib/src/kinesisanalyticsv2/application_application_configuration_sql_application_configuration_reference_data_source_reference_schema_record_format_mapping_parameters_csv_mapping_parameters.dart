// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceReferenceSchemaRecordFormatMappingParametersCsvMappingParameters({
  /// Column delimiter. For example, in a CSV format, a comma (`,`) is the typical column delimiter.
  required final pulumi.Input<String> recordColumnDelimiter,

  /// Row delimiter. For example, in a CSV format, `\n` is the typical row delimiter.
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
