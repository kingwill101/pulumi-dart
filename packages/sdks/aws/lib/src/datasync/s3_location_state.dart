// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 's3_location_s3_config.dart';

/// Input properties used for looking up and filtering S3Location resources.
class const S3LocationState({
  /// (Amazon S3 on Outposts only) ARN of the DataSync agent on the Outpost.
  final pulumi.Input<List<String>?>? agentArns,

  /// ARN of the DataSync Location.
  final pulumi.Input<String?>? arn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the S3 bucket, or the Amazon S3 access point if the S3 bucket is located on an AWS Outposts resource.
  final pulumi.Input<String?>? s3BucketArn,

  /// Configuration block containing information for connecting to S3.
  final pulumi.Input<S3LocationS3Config?>? s3Config,

  /// Amazon S3 storage class that you want to store your files in when this location is used as a task destination. [Valid values](https://docs.aws.amazon.com/datasync/latest/userguide/create-s3-location.html#using-storage-classes)
  final pulumi.Input<String?>? s3StorageClass,

  /// Prefix to perform actions as source or destination.
  final pulumi.Input<String?>? subdirectory,

  /// Key-value pairs of resource tags to assign to the DataSync Location. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<String?>? uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'agentArns': ?agentArns,
      'arn': ?arn,
      'region': ?region,
      's3BucketArn': ?s3BucketArn,
      's3Config':
          ?pulumi.Input.mapOptionalInputValue<
            S3LocationS3Config,
            Map<String, dynamic>
          >(s3Config, (value) => value.toMap()),
      's3StorageClass': ?s3StorageClass,
      'subdirectory': ?subdirectory,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'uri': ?uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      agentArns: pulumi.decodeOptionalInput(
        map['agentArns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3BucketArn: pulumi.decodeOptionalInput(
        map['s3BucketArn'],
        pulumi.decodeString,
      ),
      s3Config: pulumi.decodeOptionalObjectInput(
        map['s3Config'],
        S3LocationS3Config.fromMap,
      ),
      s3StorageClass: pulumi.decodeOptionalInput(
        map['s3StorageClass'],
        pulumi.decodeString,
      ),
      subdirectory: pulumi.decodeOptionalInput(
        map['subdirectory'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeOptionalInput(map['uri'], pulumi.decodeString),
    );
  }
}
