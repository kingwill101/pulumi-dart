// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalyticsConfigurationStorageClassAnalysisDataExportDestinationS3BucketDestination({
  /// Account ID that owns the destination bucket.
  final pulumi.Input<String?>? bucketAccountId,

  /// ARN of the destination bucket.
  required final pulumi.Input<String> bucketArn,

  /// Output format of exported analytics data. Allowed values: `CSV`. Default value: `CSV`.
  final pulumi.Input<String?>? format,

  /// Prefix to append to exported analytics data.
  final pulumi.Input<String?>? prefix,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketAccountId': ?bucketAccountId,
      'bucketArn': bucketArn,
      'format': ?format,
      'prefix': ?prefix,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketAccountId: pulumi.decodeOptionalInput(
        map['bucketAccountId'],
        pulumi.decodeString,
      ),
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
    );
  }
}
