// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'trail_advanced_event_selector.dart';
import 'trail_event_selector.dart';
import 'trail_insight_selector.dart';

/// Input properties used for looking up and filtering Trail resources.
class const TrailState({
  /// Specifies an advanced event selector for enabling data event logging. Fields documented below. Conflicts with `eventSelector`.
  final pulumi.Input<List<TrailAdvancedEventSelector>?>? advancedEventSelectors,

  /// ARN of the trail.
  final pulumi.Input<String?>? arn,

  /// Log group name using an ARN that represents the log group to which CloudTrail logs will be delivered. Note that CloudTrail requires the Log Stream wildcard.
  final pulumi.Input<String?>? cloudWatchLogsGroupArn,

  /// Role for the CloudWatch Logs endpoint to assume to write to a user’s log group.
  final pulumi.Input<String?>? cloudWatchLogsRoleArn,

  /// Whether log file integrity validation is enabled. Defaults to `false`.
  final pulumi.Input<bool?>? enableLogFileValidation,

  /// Enables logging for the trail. When set to `true`, logging is started by calling the [`StartLogging`](https://docs.aws.amazon.com/awscloudtrail/latest/APIReference/API_StartLogging.html) API. When set to `false`, logging is stopped by calling the [`StopLogging`](https://docs.aws.amazon.com/awscloudtrail/latest/APIReference/API_StopLogging.html) API. Defaults to `true`.
  final pulumi.Input<bool?>? enableLogging,

  /// Specifies an event selector for enabling data event logging. Fields documented below. Please note the [CloudTrail limits](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/WhatIsCloudTrail-Limits.html) when configuring these. Conflicts with `advancedEventSelector`.
  final pulumi.Input<List<TrailEventSelector>?>? eventSelectors,

  /// Region in which the trail was created.
  final pulumi.Input<String?>? homeRegion,

  /// Whether the trail is publishing events from global services such as IAM to the log files. Defaults to `true`.
  final pulumi.Input<bool?>? includeGlobalServiceEvents,

  /// Configuration block for identifying unusual operational activity. See details below.
  final pulumi.Input<List<TrailInsightSelector>?>? insightSelectors,

  /// Whether the trail is created in the current region or in all regions. Defaults to `false`.
  final pulumi.Input<bool?>? isMultiRegionTrail,

  /// Whether the trail is an AWS Organizations trail. Organization trails log events for the master account and all member accounts. Can only be created in the organization master account. Defaults to `false`.
  final pulumi.Input<bool?>? isOrganizationTrail,

  /// KMS key ARN to use to encrypt the logs delivered by CloudTrail.
  final pulumi.Input<String?>? kmsKeyId,

  /// Name of the trail.
  final pulumi.Input<String?>? name,

  /// Whether CloudTrail logs events it generates when delivering log files to the trail's destinations, such as Amazon S3 and CloudWatch Logs. Set to `false` to suppress these events. See [Recursive logging](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/cloudtrail-trail-recursive-logging.html) for details. If not specified, defaults to `true`.
  final pulumi.Input<bool?>? recursiveLogging,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Name of the S3 bucket designated for publishing log files.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? s3BucketName,

  /// S3 key prefix that follows the name of the bucket you have designated for log file delivery.
  final pulumi.Input<String?>? s3KeyPrefix,

  /// ARN of the Amazon SNS topic that CloudTrail uses to send notifications when log files are delivered.
  final pulumi.Input<String?>? snsTopicArn,

  /// Name of the Amazon SNS topic defined for notification of log file delivery. Specify the SNS topic ARN if it resides in another region.
  final pulumi.Input<String?>? snsTopicName,

  /// Map of tags to assign to the trail. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advancedEventSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrailAdvancedEventSelector>,
            List<Map<String, dynamic>>
          >(
            advancedEventSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  TrailAdvancedEventSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'arn': ?arn,
      'cloudWatchLogsGroupArn': ?cloudWatchLogsGroupArn,
      'cloudWatchLogsRoleArn': ?cloudWatchLogsRoleArn,
      'enableLogFileValidation': ?enableLogFileValidation,
      'enableLogging': ?enableLogging,
      'eventSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrailEventSelector>,
            List<Map<String, dynamic>>
          >(
            eventSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  TrailEventSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'homeRegion': ?homeRegion,
      'includeGlobalServiceEvents': ?includeGlobalServiceEvents,
      'insightSelectors':
          ?pulumi.Input.mapOptionalInputValue<
            List<TrailInsightSelector>,
            List<Map<String, dynamic>>
          >(
            insightSelectors,
            (value) =>
                pulumi.Input.encodeList<
                  TrailInsightSelector,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'isMultiRegionTrail': ?isMultiRegionTrail,
      'isOrganizationTrail': ?isOrganizationTrail,
      'kmsKeyId': ?kmsKeyId,
      'name': ?name,
      'recursiveLogging': ?recursiveLogging,
      'region': ?region,
      's3BucketName': ?s3BucketName,
      's3KeyPrefix': ?s3KeyPrefix,
      'snsTopicArn': ?snsTopicArn,
      'snsTopicName': ?snsTopicName,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advancedEventSelectors: pulumi.decodeOptionalInput(
        map['advancedEventSelectors'],
        (value) =>
            pulumi.decodeObjectList(value, TrailAdvancedEventSelector.fromMap),
      ),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cloudWatchLogsGroupArn: pulumi.decodeOptionalInput(
        map['cloudWatchLogsGroupArn'],
        pulumi.decodeString,
      ),
      cloudWatchLogsRoleArn: pulumi.decodeOptionalInput(
        map['cloudWatchLogsRoleArn'],
        pulumi.decodeString,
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
        (value) => pulumi.decodeObjectList(value, TrailEventSelector.fromMap),
      ),
      homeRegion: pulumi.decodeOptionalInput(
        map['homeRegion'],
        pulumi.decodeString,
      ),
      includeGlobalServiceEvents: pulumi.decodeOptionalInput(
        map['includeGlobalServiceEvents'],
        pulumi.decodeBool,
      ),
      insightSelectors: pulumi.decodeOptionalInput(
        map['insightSelectors'],
        (value) => pulumi.decodeObjectList(value, TrailInsightSelector.fromMap),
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
      recursiveLogging: pulumi.decodeOptionalInput(
        map['recursiveLogging'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3BucketName: pulumi.decodeOptionalInput(
        map['s3BucketName'],
        pulumi.decodeString,
      ),
      s3KeyPrefix: pulumi.decodeOptionalInput(
        map['s3KeyPrefix'],
        pulumi.decodeString,
      ),
      snsTopicArn: pulumi.decodeOptionalInput(
        map['snsTopicArn'],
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
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
