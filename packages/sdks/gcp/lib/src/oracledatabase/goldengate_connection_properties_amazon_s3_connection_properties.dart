// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesAmazonS3ConnectionProperties({
  /// Access key ID to access the Amazon S3 bucket.
  final pulumi.Input<String?>? accessKeyId,

  /// The Amazon Endpoint for S3.
  final pulumi.Input<String?>? endpoint,

  /// The name of the AWS region where the bucket is created.
  final pulumi.Input<String?>? region,

  /// Secret access key to access the Amazon S3 bucket.
  final pulumi.Input<String?>? secretAccessKeySecret,

  /// The technology type of AmazonS3Connection.
  final pulumi.Input<String?>? technologyType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': ?accessKeyId,
      'endpoint': ?endpoint,
      'region': ?region,
      'secretAccessKeySecret': ?secretAccessKeySecret,
      'technologyType': ?technologyType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeOptionalInput(
        map['accessKeyId'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretAccessKeySecret: pulumi.decodeOptionalInput(
        map['secretAccessKeySecret'],
        pulumi.decodeString,
      ),
      technologyType: pulumi.decodeOptionalInput(
        map['technologyType'],
        pulumi.decodeString,
      ),
    );
  }
}
