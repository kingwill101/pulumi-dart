// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering BucketAccessKey resources.
class const BucketAccessKeyState({
  /// Access key ID.
  final pulumi.Input<String?>? accessKeyId,

  /// Name of the bucket that the access key will belong to and grant access to.
  final pulumi.Input<String?>? bucketName,

  /// Date and time when the access key was created.
  final pulumi.Input<String?>? createdAt,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Secret access key used to sign requests. This attribute is not available for imported resources. Note that this will be written to the state file.
  final pulumi.Input<String?>? secretAccessKey,

  /// Status of the access key.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessKeyId': ?accessKeyId,
      'bucketName': ?bucketName,
      'createdAt': ?createdAt,
      'region': ?region,
      'secretAccessKey': ?secretAccessKey,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessKeyId: pulumi.decodeOptionalInput(
        map['accessKeyId'],
        pulumi.decodeString,
      ),
      bucketName: pulumi.decodeOptionalInput(
        map['bucketName'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretAccessKey: pulumi.decodeOptionalInput(
        map['secretAccessKey'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
