// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IcebergCatalogFederatedCatalogOptionsGlueCatalogInfo({
  /// The AWS region where the Glue catalog is located.
  required final pulumi.Input<String> awsRegion,

  /// The ARN of the AWS IAM role to assume for accessing the Glue catalog.
  required final pulumi.Input<String> awsRoleArn,

  /// The AWS Glue warehouse identifier (account ID or S3 table bucket).
  required final pulumi.Input<String> warehouse,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsRegion': awsRegion,
      'awsRoleArn': awsRoleArn,
      'warehouse': warehouse,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsRegion: pulumi.decodeInput(map['awsRegion'], pulumi.decodeString),
      awsRoleArn: pulumi.decodeInput(map['awsRoleArn'], pulumi.decodeString),
      warehouse: pulumi.decodeInput(map['warehouse'], pulumi.decodeString),
    );
  }
}
