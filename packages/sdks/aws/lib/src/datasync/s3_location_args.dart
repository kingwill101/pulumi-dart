// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_location_s3_config.dart';

/// {@template pulumi_datasync_s3_location_s3_location_args_doc}
/// The set of arguments for S3Location.
/// {@endtemplate}
/// {@macro pulumi_datasync_s3_location_s3_location_args_doc}
class const S3LocationArgs({
  /// (Amazon S3 on Outposts only) ARN of the DataSync agent on the Outpost.
  final pulumi.Input<List<String>?>? agentArns,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the S3 bucket, or the Amazon S3 access point if the S3 bucket is located on an AWS Outposts resource.
  required final pulumi.Input<String> s3BucketArn,

  /// Configuration block containing information for connecting to S3.
  required final pulumi.Input<S3LocationS3Config> s3Config,

  /// Amazon S3 storage class that you want to store your files in when this location is used as a task destination. [Valid values](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#using-storage-classes)
  final pulumi.Input<String?>? s3StorageClass,

  /// Prefix to perform actions as source or destination.
  required final pulumi.Input<String> subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentArns': ?agentArns,
      'region': ?region,
      's3BucketArn': s3BucketArn,
      's3Config':
          pulumi.Input.mapInputValue<S3LocationS3Config, Map<String, dynamic>>(
            s3Config,
            (value) => value.toMap(),
          ),
      's3StorageClass': ?s3StorageClass,
      'subdirectory': subdirectory,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentArns: pulumi.decodeOptionalInput(
        map['agentArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3BucketArn: pulumi.decodeInput(map['s3BucketArn'], pulumi.decodeString),
      s3Config: pulumi.decodeObjectInput(
        map['s3Config'],
        S3LocationS3Config.fromMap,
      ),
      s3StorageClass: pulumi.decodeOptionalInput(
        map['s3StorageClass'],
        pulumi.decodeString,
      ),
      subdirectory: pulumi.decodeInput(
        map['subdirectory'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
