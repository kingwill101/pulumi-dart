// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'report_group_export_config_s3_destination.dart';

class const ReportGroupExportConfig({
  /// contains information about the S3 bucket where the run of a report is exported. see S3 Destination documented below.
  final pulumi.Input<ReportGroupExportConfigS3Destination?>? s3Destination,

  /// The export configuration type. Valid values are `S3` and `NO_EXPORT`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      's3Destination':
          ?pulumi.Input.mapOptionalInputValue<
            ReportGroupExportConfigS3Destination,
            Map<String, dynamic>
          >(s3Destination, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      s3Destination: pulumi.decodeOptionalObjectInput(
        map['s3Destination'],
        ReportGroupExportConfigS3Destination.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
