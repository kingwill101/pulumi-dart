// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_s3_get_bucket_objects_get_bucket_objects_args_doc}
/// Arguments for getBucketObjects.
/// {@endtemplate}
/// {@macro pulumi_s3_get_bucket_objects_get_bucket_objects_args_doc}
class const GetBucketObjectsArgs({
  /// Lists object keys in this S3 bucket. Alternatively, an [S3 access point](https://docs.aws.amazon.com/AmazonS3/latest/dev/using-access-points.html) ARN can be specified. Use the `aws.s3.getObjects` data source instead.
  required final pulumi.Input<String> bucket,

  /// Character used to group keys (Default: none)
  final pulumi.Input<String?>? delimiter,

  /// Encodes keys using this method (Default: none; besides none, only "url" can be used)
  final pulumi.Input<String?>? encodingType,

  /// Boolean specifying whether to populate the owner list (Default: false)
  final pulumi.Input<bool?>? fetchOwner,

  /// Maximum object keys to return (Default: 1000)
  final pulumi.Input<int?>? maxKeys,

  /// Limits results to object keys with this prefix (Default: none)
  final pulumi.Input<String?>? prefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Returns key names lexicographically after a specific object key in your bucket (Default: none; S3 lists object keys in UTF-8 character encoding in lexicographical order)
  final pulumi.Input<String?>? startAfter,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bucket': bucket,
      'delimiter': ?delimiter,
      'encodingType': ?encodingType,
      'fetchOwner': ?fetchOwner,
      'maxKeys': ?maxKeys,
      'prefix': ?prefix,
      'region': ?region,
      'startAfter': ?startAfter,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bucket: pulumi.decodeInput(map['bucket'], pulumi.decodeString),
      delimiter: pulumi.decodeOptionalInput(
        map['delimiter'],
        pulumi.decodeString,
      ),
      encodingType: pulumi.decodeOptionalInput(
        map['encodingType'],
        pulumi.decodeString,
      ),
      fetchOwner: pulumi.decodeOptionalInput(
        map['fetchOwner'],
        pulumi.decodeBool,
      ),
      maxKeys: pulumi.decodeOptionalInput(map['maxKeys'], pulumi.decodeInt),
      prefix: pulumi.decodeOptionalInput(map['prefix'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      startAfter: pulumi.decodeOptionalInput(
        map['startAfter'],
        pulumi.decodeString,
      ),
    );
  }
}
