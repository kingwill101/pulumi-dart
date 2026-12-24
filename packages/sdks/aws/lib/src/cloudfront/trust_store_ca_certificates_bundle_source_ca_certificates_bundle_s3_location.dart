// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TrustStoreCaCertificatesBundleSourceCaCertificatesBundleS3Location({
  /// S3 bucket name containing the CA certificates bundle.
  required final pulumi.Input<String> bucket,

  /// S3 object key for the CA certificates bundle.
  required final pulumi.Input<String> key,

  /// AWS region of the S3 bucket.
  required final pulumi.Input<String> region,

  /// S3 object version ID for the CA certificates bundle.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'key': key,
      'region': region,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      key: pulumi.decodeInput(map['key'], pulumi.decodeString),
      region: pulumi.decodeInput(map['region'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
