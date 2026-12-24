// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ApplicationApplicationConfigurationSqlApplicationConfigurationReferenceDataSourceS3ReferenceDataSource({
  /// ARN of the S3 bucket.
  required final pulumi.Input<String> bucketArn,

  /// Object key name containing the reference data.
  required final pulumi.Input<String> fileKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketArn': bucketArn, 'fileKey': fileKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketArn: pulumi.decodeInput(map['bucketArn'], pulumi.decodeString),
      fileKey: pulumi.decodeInput(map['fileKey'], pulumi.decodeString),
    );
  }
}
