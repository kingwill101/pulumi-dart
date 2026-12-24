// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import '../awsx/optional_log_group.dart';
import '../awsx/required_bucket.dart';

import 'package:pulumi_aws/cloudtrail.dart' as pulumi_aws_cloudtrail;

/// {@template pulumi_cloudtrail_trail_args_doc}
/// The set of arguments for Trail.
/// {@endtemplate}
/// {@macro pulumi_cloudtrail_trail_args_doc}
class const TrailArgs({
  /// Specifies an advanced event selector for enabling data event logging. Fields documented below. Conflicts with `eventSelector`.
  final pulumi.Input<List<pulumi_aws_cloudtrail.TrailAdvancedEventSelector>?>?
  advancedEventSelectors,

  /// Log group to which CloudTrail logs will be delivered.
  final pulumi.Input<OptionalLogGroup?>? cloudWatchLogsGroup,

  /// Whether log file integrity validation is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? enableLogFileValidation,

  /// Enables logging for the trail. When set to `true`, logging is started by calling the [`StartLogging`](https://docs.aws.amazon.com/awscloudtrail/latest/APIReference/API_StartLogging.html) API. When set to `false`, logging is stopped by calling the [`StopLogging`](https://docs.aws.amazon.com/awscloudtrail/latest/APIReference/API_StopLogging.html) API. Defaults to `true`.
  final pulumi.Input<bool?>? enableLogging,

  /// Specifies an event selector for enabling data event logging. Fields documented below. Please note the [CloudTrail limits](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/WhatIsCloudTrail-Limits.html) when configuring these. Conflicts with `advancedEventSelector`.
  final pulumi.Input<List<pulumi_aws_cloudtrail.TrailEventSelector>?>?
  eventSelectors,

  /// Whether the trail is publishing events from global services such as IAM to the log files. Defaults to `true`.
  final pulumi.Input<bool?>? includeGlobalServiceEvents,

  /// Configuration block for identifying unusual operational activity. See details below.
  final pulumi.Input<List<pulumi_aws_cloudtrail.TrailInsightSelector>?>?
  insightSelectors,

  /// Whether the trail is created in the current region or in all regions. Defaults to `false`.
  final pulumi.Input<bool?>? isMultiRegionTrail,

  /// Whether the trail is an AWS Organizations trail. Organization trails log events for the master account and all member accounts. Can only be created in the organization master account. Defaults to `false`.
  final pulumi.Input<bool?>? isOrganizationTrail,

  /// KMS key ARN to use to encrypt the logs delivered by CloudTrail.
  final pulumi.Input<String?>? kmsKeyId,

  /// Name of the trail.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// S3 bucket designated for publishing log files.
  final pulumi.Input<RequiredBucket?>? s3Bucket,

  /// S3 key prefix that follows the name of the bucket you have designated for log file delivery.
  final pulumi.Input<String?>? s3KeyPrefix,

  /// Name of the Amazon SNS topic defined for notification of log file delivery. Specify the SNS topic ARN if it resides in another region.
  final pulumi.Input<String?>? snsTopicName,

  /// Map of tags to assign to the trail. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedEventSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_cloudtrail.TrailAdvancedEventSelector>,
            List<Map<String, dynamic>>
          >(
            advancedEventSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_cloudtrail.TrailAdvancedEventSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cloudWatchLogsGroup':
          ?pulumi.Input.mapOptionalInputValue<
            OptionalLogGroup,
            Map<String, dynamic>
          >(cloudWatchLogsGroup, (value) => value.toMap()),
      'enableLogFileValidation': ?enableLogFileValidation,
      'enableLogging': ?enableLogging,
      'eventSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_cloudtrail.TrailEventSelector>,
            List<Map<String, dynamic>>
          >(
            eventSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_cloudtrail.TrailEventSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'includeGlobalServiceEvents': ?includeGlobalServiceEvents,
      'insightSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<pulumi_aws_cloudtrail.TrailInsightSelector>,
            List<Map<String, dynamic>>
          >(
            insightSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  pulumi_aws_cloudtrail.TrailInsightSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isMultiRegionTrail': ?isMultiRegionTrail,
      'isOrganizationTrail': ?isOrganizationTrail,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'region': ?region,
      's3Bucket':
          ?pulumi.Input.mapOptionalInputValue<
            RequiredBucket,
            Map<String, dynamic>
          >(s3Bucket, (value) => value.toMap()),
      's3KeyPrefix': ?s3KeyPrefix,
      'snsTopicName': ?snsTopicName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedEventSelectors: pulumi.decodeOptionalInput(
        map['advancedEventSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          pulumi_aws_cloudtrail.TrailAdvancedEventSelector.fromMap,
        ),
      ),
      cloudWatchLogsGroup: pulumi.decodeOptionalObjectInput(
        map['cloudWatchLogsGroup'],
        OptionalLogGroup.fromMap,
      ),
      enableLogFileValidation: pulumi.decodeOptionalInput(
        map['enableLogFileValidation'],
        pulumi.decodeBool,
      ),
      enableLogging: pulumi.decodeOptionalInput(
        map['enableLogging'],
        pulumi.decodeBool,
      ),
      eventSelectors: pulumi.decodeOptionalInput(
        map['eventSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          pulumi_aws_cloudtrail.TrailEventSelector.fromMap,
        ),
      ),
      includeGlobalServiceEvents: pulumi.decodeOptionalInput(
        map['includeGlobalServiceEvents'],
        pulumi.decodeBool,
      ),
      insightSelectors: pulumi.decodeOptionalInput(
        map['insightSelectors'],
        (value) => pulumi.decodeObjectList(
          value,
          pulumi_aws_cloudtrail.TrailInsightSelector.fromMap,
        ),
      ),
      isMultiRegionTrail: pulumi.decodeOptionalInput(
        map['isMultiRegionTrail'],
        pulumi.decodeBool,
      ),
      isOrganizationTrail: pulumi.decodeOptionalInput(
        map['isOrganizationTrail'],
        pulumi.decodeBool,
      ),
      kmsKeyId: pulumi.decodeOptionalInput(
        map['kmsKeyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3Bucket: pulumi.decodeOptionalObjectInput(
        map['s3Bucket'],
        RequiredBucket.fromMap,
      ),
      s3KeyPrefix: pulumi.decodeOptionalInput(
        map['s3KeyPrefix'],
        pulumi.decodeString,
      ),
      snsTopicName: pulumi.decodeOptionalInput(
        map['snsTopicName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
