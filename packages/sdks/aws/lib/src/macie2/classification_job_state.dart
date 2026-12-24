// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classification_job_s3_job_definition.dart';
import 'classification_job_schedule_frequency.dart';
import 'classification_job_user_paused_detail.dart';

/// Input properties used for looking up and filtering ClassificationJob resources.
class const ClassificationJobState({
  /// Date and time, in UTC and extended RFC 3339 format, when the job was created.
  final pulumi.Input<String?>? createdAt,

  /// Custom data identifiers to use for data analysis and classification.
  final pulumi.Input<List<String>?>? customDataIdentifierIds,

  /// Custom description of the job. Can contain as many as 200 characters.
  final pulumi.Input<String?>? description,

  /// Whether to analyze all existing, eligible objects immediately after the job is created.
  final pulumi.Input<bool?>? initialRun,

  /// ARN of the classification job.
  final pulumi.Input<String?>? jobArn,

  /// Unique identifier (ID) of the classification job.
  final pulumi.Input<String?>? jobId,

  /// Status for the job. Valid values are `CANCELLED`, `RUNNING` and `USER_PAUSED`.
  final pulumi.Input<String?>? jobStatus,

  /// Schedule for running the job. Valid values are `ONE_TIME`, to run the job only once, and `SCHEDULED`, to run the job on a daily, weekly, or monthly basis. When set to `SCHEDULED`, use `scheduleFrequency` to define the recurrence pattern for the job.
  final pulumi.Input<String?>? jobType,

  /// Custom name for the job. Can contain as many as 500 characters. If omitted, Terraform assigns a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// S3 buckets that contain the objects to analyze, and the scope of that analysis. See `s3JobDefinition` Block for details.
  final pulumi.Input<ClassificationJobS3JobDefinition?>? s3JobDefinition,

  /// Sampling depth, as a percentage, to apply when processing objects. This value determines the percentage of eligible objects that the job analyzes. If this value is less than 100, Amazon Macie selects the objects to analyze at random, up to the specified percentage, and analyzes all the data in those objects.
  final pulumi.Input<int?>? samplingPercentage,

  /// Recurrence pattern for running the job. To run the job only once, omit this argument and set `jobType` to `ONE_TIME`. See `scheduleFrequency` Block for details.
  final pulumi.Input<ClassificationJobScheduleFrequency?>? scheduleFrequency,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// If the current status of the job is `USER_PAUSED`, information about when the job was paused and when the job or job run will expire and be cancelled if it isn't resumed. This value is present only if `jobStatus` is `USER_PAUSED`. See `userPausedDetails` Block for details.
  final pulumi.Input<List<ClassificationJobUserPausedDetail>?>?
  userPausedDetails,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'customDataIdentifierIds': ?customDataIdentifierIds,
      'description': ?description,
      'initialRun': ?initialRun,
      'jobArn': ?jobArn,
      'jobId': ?jobId,
      'jobStatus': ?jobStatus,
      'jobType': ?jobType,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      's3JobDefinition':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobS3JobDefinition,
            Map<String, dynamic>
          >(s3JobDefinition, (value) => value.toMap()),
      'samplingPercentage': ?samplingPercentage,
      'scheduleFrequency':
          ?pulumi.Input.mapOptionalInputValue<
            ClassificationJobScheduleFrequency,
            Map<String, dynamic>
          >(scheduleFrequency, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'userPausedDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<ClassificationJobUserPausedDetail>,
            List<Map<String, dynamic>>
          >(
            userPausedDetails,
            (value) =>
                pulumi.Input.encodeList<
                  ClassificationJobUserPausedDetail,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      customDataIdentifierIds: pulumi.decodeOptionalInput(
        map['customDataIdentifierIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      initialRun: pulumi.decodeOptionalInput(
        map['initialRun'],
        pulumi.decodeBool,
      ),
      jobArn: pulumi.decodeOptionalInput(map['jobArn'], pulumi.decodeString),
      jobId: pulumi.decodeOptionalInput(map['jobId'], pulumi.decodeString),
      jobStatus: pulumi.decodeOptionalInput(
        map['jobStatus'],
        pulumi.decodeString,
      ),
      jobType: pulumi.decodeOptionalInput(map['jobType'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3JobDefinition: pulumi.decodeOptionalObjectInput(
        map['s3JobDefinition'],
        ClassificationJobS3JobDefinition.fromMap,
      ),
      samplingPercentage: pulumi.decodeOptionalInput(
        map['samplingPercentage'],
        pulumi.decodeInt,
      ),
      scheduleFrequency: pulumi.decodeOptionalObjectInput(
        map['scheduleFrequency'],
        ClassificationJobScheduleFrequency.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userPausedDetails: pulumi.decodeOptionalInput(
        map['userPausedDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          ClassificationJobUserPausedDetail.fromMap,
        ),
      ),
    );
  }
}
