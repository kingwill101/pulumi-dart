// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GoldengateConnectionPropertiesIcebergConnectionPropertiesStorageAmazonS3IcebergStorage({
  /// The access key ID of Amazon S3.
  required final pulumi.Input<String> accessKeyId,

  /// The bucket of Amazon S3.
  required final pulumi.Input<String> bucket,

  /// The endpoint of Amazon S3.
  final pulumi.Input<String?>? endpoint,

  /// The region of Amazon S3.
  required final pulumi.Input<String> region,

  /// The scheme type of Amazon S3.
  /// Possible values:
  /// S3
  /// S3A
  required final pulumi.Input<String> schemeType,

  /// The secret access key of Amazon S3.
  final pulumi.Input<String?>? secretAccessKeySecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': accessKeyId,
      'bucket': bucket,
      'endpoint': ?endpoint,
      'region': region,
      'schemeType': schemeType,
      'secretAccessKeySecret': ?secretAccessKeySecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeInput(map['accessKeyId'], pulumi.decodeString),
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      schemeType: pulumi.decodeInput(map['schemeType'], pulumi.decodeString),
      secretAccessKeySecret: pulumi.decodeOptionalInput(
        map['secretAccessKeySecret'],
        pulumi.decodeString,
      ),
    );
  }
}
