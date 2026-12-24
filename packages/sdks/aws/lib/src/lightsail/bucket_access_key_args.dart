// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_lightsail_bucket_access_key_bucket_access_key_args_doc}
/// The set of arguments for BucketAccessKey.
/// {@endtemplate}
/// {@macro pulumi_lightsail_bucket_access_key_bucket_access_key_args_doc}
class const BucketAccessKeyArgs({
  /// Name of the bucket that the access key will belong to and grant access to.
  required final pulumi.Input<String> bucketName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bucketName': bucketName, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucketName: pulumi.decodeInput(map['bucketName'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
    );
  }
}
