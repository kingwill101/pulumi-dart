// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ExportExportDestinationConfigurationS3DestinationS3OutputConfiguration({
  /// Compression type for the data export. Valid values `GZIP`, `PARQUET`.
  required final pulumi.Input<String> compression,

  /// File format for the data export. Valid values `TEXT_OR_CSV` or `PARQUET`.
  required final pulumi.Input<String> format,

  /// Output type for the data export. Valid value `CUSTOM`.
  required final pulumi.Input<String> outputType,

  /// Rule to follow when generating a version of the data export file. You have the choice to overwrite the previous version or to be delivered in addition to the previous versions. Overwriting exports can save on Amazon S3 storage costs. Creating new export versions allows you to track the changes in cost and usage data over time. Valid values `CREATE_NEW_REPORT` or `OVERWRITE_REPORT`.
  required final pulumi.Input<String> overwrite,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compression': compression,
      'format': format,
      'outputType': outputType,
      'overwrite': overwrite,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compression: pulumi.decodeInput(map['compression'], pulumi.decodeString),
      format: pulumi.decodeInput(map['format'], pulumi.decodeString),
      outputType: pulumi.decodeInput(map['outputType'], pulumi.decodeString),
      overwrite: pulumi.decodeInput(map['overwrite'], pulumi.decodeString),
    );
  }
}
