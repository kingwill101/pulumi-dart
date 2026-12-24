// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'task_excludes.dart';
import 'task_includes.dart';
import 'task_options.dart';
import 'task_schedule.dart';
import 'task_task_report_config.dart';

/// Input properties used for looking up and filtering Task resources.
class const TaskState({
  /// ARN of the DataSync Task.
  final pulumi.Input<String?>? arn,

  /// ARN of the CloudWatch Log Group that is used to monitor and log events in the sync task.
  final pulumi.Input<String?>? cloudwatchLogGroupArn,

  /// ARN of destination DataSync Location.
  final pulumi.Input<String?>? destinationLocationArn,

  /// Filter rules that determines which files to exclude from a task.
  final pulumi.Input<TaskExcludes?>? excludes,

  /// Filter rules that determines which files to include in a task.
  final pulumi.Input<TaskIncludes?>? includes,

  /// Name of the DataSync Task.
  final pulumi.Input<String?>? name,

  /// Configuration block containing option that controls the default behavior when you start an execution of this DataSync Task. For each individual task execution, you can override these options by specifying an overriding configuration in those executions.
  final pulumi.Input<TaskOptions?>? options,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specifies a schedule used to periodically transfer files from a source to a destination location.
  final pulumi.Input<TaskSchedule?>? schedule,

  /// ARN of source DataSync Location.
  final pulumi.Input<String?>? sourceLocationArn,

  /// Key-value pairs of resource tags to assign to the DataSync Task. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// One of the following task modes for your data transfer:
  /// * `BASIC` (default) - Transfer files or objects between Amazon Web Services storage and on-premises, edge, or other cloud storage.
  /// * `ENHANCED` - Transfer virtually unlimited numbers of objects with enhanced metrics, more detailed logs, and higher performance than Basic mode. Currently available for transfers between Amazon S3 locations.
  final pulumi.Input<String?>? taskMode,

  /// Configuration block containing the configuration of a DataSync Task Report. See `taskReportConfig` below.
  final pulumi.Input<TaskTaskReportConfig?>? taskReportConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'cloudwatchLogGroupArn': ?cloudwatchLogGroupArn,
      'destinationLocationArn': ?destinationLocationArn,
      'excludes':
          ?pulumi.Input.mapOptionalInputValue<
            TaskExcludes,
            Map<String, dynamic>
          >(excludes, (value) => value.toMap()),
      'includes':
          ?pulumi.Input.mapOptionalInputValue<
            TaskIncludes,
            Map<String, dynamic>
          >(includes, (value) => value.toMap()),
      'name': ?name,
      'options':
          ?pulumi.Input.mapOptionalInputValue<
            TaskOptions,
            Map<String, dynamic>
          >(options, (value) => value.toMap()),
      'region': ?region,
      'schedule':
          ?pulumi.Input.mapOptionalInputValue<
            TaskSchedule,
            Map<String, dynamic>
          >(schedule, (value) => value.toMap()),
      'sourceLocationArn': ?sourceLocationArn,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'taskMode': ?taskMode,
      'taskReportConfig':
          ?pulumi.Input.mapOptionalInputValue<
            TaskTaskReportConfig,
            Map<String, dynamic>
          >(taskReportConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      cloudwatchLogGroupArn: pulumi.decodeOptionalInput(
        map['cloudwatchLogGroupArn'],
        pulumi.decodeString,
      ),
      destinationLocationArn: pulumi.decodeOptionalInput(
        map['destinationLocationArn'],
        pulumi.decodeString,
      ),
      excludes: pulumi.decodeOptionalObjectInput(
        map['excludes'],
        TaskExcludes.fromMap,
      ),
      includes: pulumi.decodeOptionalObjectInput(
        map['includes'],
        TaskIncludes.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      options: pulumi.decodeOptionalObjectInput(
        map['options'],
        TaskOptions.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      schedule: pulumi.decodeOptionalObjectInput(
        map['schedule'],
        TaskSchedule.fromMap,
      ),
      sourceLocationArn: pulumi.decodeOptionalInput(
        map['sourceLocationArn'],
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
      taskMode: pulumi.decodeOptionalInput(
        map['taskMode'],
        pulumi.decodeString,
      ),
      taskReportConfig: pulumi.decodeOptionalObjectInput(
        map['taskReportConfig'],
        TaskTaskReportConfig.fromMap,
      ),
    );
  }
}
