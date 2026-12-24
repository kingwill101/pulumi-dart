// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'classification_job_s3_job_definition.dart';
import 'classification_job_schedule_frequency.dart';

/// {@template pulumi_macie2_classification_job_classification_job_args_doc}
/// The set of arguments for ClassificationJob.
/// {@endtemplate}
/// {@macro pulumi_macie2_classification_job_classification_job_args_doc}
class const ClassificationJobArgs({
  /// Custom data identifiers to use for data analysis and classification.
  final pulumi.Input<List<String>?>? customDataIdentifierIds,

  /// Custom description of the job. Can contain as many as 200 characters.
  final pulumi.Input<String?>? description,

  /// Whether to analyze all existing, eligible objects immediately after the job is created.
  final pulumi.Input<bool?>? initialRun,

  /// Status for the job. Valid values are `CANCELLED`, `RUNNING` and `USER_PAUSED`.
  final pulumi.Input<String?>? jobStatus,

  /// Schedule for running the job. Valid values are `ONE_TIME`, to run the job only once, and `SCHEDULED`, to run the job on a daily, weekly, or monthly basis. When set to `SCHEDULED`, use `scheduleFrequency` to define the recurrence pattern for the job.
  required final pulumi.Input<String> jobType,

  /// Custom name for the job. Can contain as many as 500 characters. If omitted, Terraform assigns a random, unique name. Conflicts with `namePrefix`.
  final pulumi.Input<String?>? name,

  /// Creates a unique name beginning with the specified prefix. Conflicts with `name`.
  final pulumi.Input<String?>? namePrefix,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// S3 buckets that contain the objects to analyze, and the scope of that analysis. See `s3JobDefinition` Block for details.
  required final pulumi.Input<ClassificationJobS3JobDefinition> s3JobDefinition,

  /// Sampling depth, as a percentage, to apply when processing objects. This value determines the percentage of eligible objects that the job analyzes. If this value is less than 100, Amazon Macie selects the objects to analyze at random, up to the specified percentage, and analyzes all the data in those objects.
  final pulumi.Input<int?>? samplingPercentage,

  /// Recurrence pattern for running the job. To run the job only once, omit this argument and set `jobType` to `ONE_TIME`. See `scheduleFrequency` Block for details.
  final pulumi.Input<ClassificationJobScheduleFrequency?>? scheduleFrequency,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customDataIdentifierIds': ?customDataIdentifierIds,
      'description': ?description,
      'initialRun': ?initialRun,
      'jobStatus': ?jobStatus,
      'jobType': jobType,
      'name': ?name,
      'namePrefix': ?namePrefix,
      'region': ?region,
      's3JobDefinition':
          pulumi.Input.mapInputValue<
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
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      jobStatus: pulumi.decodeOptionalInput(
        map['jobStatus'],
        pulumi.decodeString,
      ),
      jobType: pulumi.decodeInput(map['jobType'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      namePrefix: pulumi.decodeOptionalInput(
        map['namePrefix'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      s3JobDefinition: pulumi.decodeObjectInput(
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
    );
  }
}
