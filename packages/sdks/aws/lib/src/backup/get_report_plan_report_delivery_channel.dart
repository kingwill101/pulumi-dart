// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetReportPlanReportDeliveryChannel({
  /// List of the format of your reports: CSV, JSON, or both.
  required final pulumi.Input<List<String>> formats,

  /// Unique name of the S3 bucket that receives your reports.
  required final pulumi.Input<String> s3BucketName,

  /// Prefix for where Backup Audit Manager delivers your reports to Amazon S3. The prefix is this part of the following path: s3://your-bucket-name/prefix/Backup/us-west-2/year/month/day/report-name.
  required final pulumi.Input<String> s3KeyPrefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'formats': formats,
      's3BucketName': s3BucketName,
      's3KeyPrefix': s3KeyPrefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      formats: pulumi.decodeInput(
        map['formats'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      s3BucketName: pulumi.decodeInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3KeyPrefix: pulumi.decodeInput(map['s3KeyPrefix'], pulumi.decodeString),
    );
  }
}
