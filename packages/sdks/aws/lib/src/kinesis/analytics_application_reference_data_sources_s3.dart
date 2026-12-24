// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AnalyticsApplicationReferenceDataSourcesS3({
  /// S3 Bucket ARN.
  required final pulumi.Input<String> bucketArn,

  /// File Key name containing reference data.
  required final pulumi.Input<String> fileKey,
  required final pulumi.Input<String> roleArn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucketArn': bucketArn,
      'fileKey': fileKey,
      'roleArn': roleArn,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
      fileKey: pulumi.decodeInput(map['fileKey'], pulumi.decodeString),
      roleArn: pulumi.decodeInput(map['roleArn'], pulumi.decodeString),
    );
  }
}
