// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_execution.dart';
import 'launch_group.dart';
import 'launch_metric_monitor.dart';
import 'launch_scheduled_splits_config.dart';

/// Input properties used for looking up and filtering Launch resources.
class const LaunchState({
  /// The ARN of the launch.
  final pulumi.Input<String?>? arn,

  /// The date and time that the launch is created.
  final pulumi.Input<String?>? createdTime,

  /// Specifies the description of the launch.
  final pulumi.Input<String?>? description,

  /// A block that contains information about the start and end times of the launch. Detailed below
  final pulumi.Input<List<LaunchExecution>?>? executions,

  /// One or up to five blocks that contain the feature and variations that are to be used for the launch. Detailed below.
  final pulumi.Input<List<LaunchGroup>?>? groups,

  /// The date and time that the launch was most recently updated.
  final pulumi.Input<String?>? lastUpdatedTime,

  /// One or up to three blocks that define the metrics that will be used to monitor the launch performance. Detailed below.
  final pulumi.Input<List<LaunchMetricMonitor>?>? metricMonitors,

  /// The name for the new launch. Minimum length of `1`. Maximum length of `127`.
  final pulumi.Input<String?>? name,

  /// The name or ARN of the project that is to contain the new launch.
  final pulumi.Input<String?>? project,

  /// When Evidently assigns a particular user session to a launch, it must use a randomization ID to determine which variation the user session is served. This randomization ID is a combination of the entity ID and randomizationSalt. If you omit randomizationSalt, Evidently uses the launch name as the randomizationSalt.
  final pulumi.Input<String?>? randomizationSalt,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A block that defines the traffic allocation percentages among the feature variations during each step of the launch. Detailed below.
  final pulumi.Input<LaunchScheduledSplitsConfig?>? scheduledSplitsConfig,

  /// The current state of the launch. Valid values are `CREATED`, `UPDATING`, `RUNNING`, `COMPLETED`, and `CANCELLED`.
  final pulumi.Input<String?>? status,

  /// If the launch was stopped, this is the string that was entered by the person who stopped the launch, to explain why it was stopped.
  final pulumi.Input<String?>? statusReason,

  /// Tags to apply to the launch. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The type of launch.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdTime': ?createdTime,
      'description': ?description,
      'executions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LaunchExecution>,
            List<Map<String, dynamic>>
          >(
            executions,
            (value) =>
                pulumi.Input.encodeList<LaunchExecution, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'groups':
          ?pulumi.Input.mapOptionalInputValue<
            List<LaunchGroup>,
            List<Map<String, dynamic>>
          >(
            groups,
            (value) =>
                pulumi.Input.encodeList<LaunchGroup, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'lastUpdatedTime': ?lastUpdatedTime,
      'metricMonitors':
          ?pulumi.Input.mapOptionalInputValue<
            List<LaunchMetricMonitor>,
            List<Map<String, dynamic>>
          >(
            metricMonitors,
            (value) =>
                pulumi.Input.encodeList<
                  LaunchMetricMonitor,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'project': ?project,
      'randomizationSalt': ?randomizationSalt,
      'region': ?region,
      'scheduledSplitsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchScheduledSplitsConfig,
            Map<String, dynamic>
          >(scheduledSplitsConfig, (value) => value.toMap()),
      'status': ?status,
      'statusReason': ?statusReason,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdTime: pulumi.decodeOptionalInput(
        map['createdTime'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      executions: pulumi.decodeOptionalInput(
        map['executions'],
        (value) => pulumi.decodeObjectList(value, LaunchExecution.fromMap),
      ),
      groups: pulumi.decodeOptionalInput(
        map['groups'],
        (value) => pulumi.decodeObjectList(value, LaunchGroup.fromMap),
      ),
      lastUpdatedTime: pulumi.decodeOptionalInput(
        map['lastUpdatedTime'],
        pulumi.decodeString,
      ),
      metricMonitors: pulumi.decodeOptionalInput(
        map['metricMonitors'],
        (value) => pulumi.decodeObjectList(value, LaunchMetricMonitor.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      randomizationSalt: pulumi.decodeOptionalInput(
        map['randomizationSalt'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scheduledSplitsConfig: pulumi.decodeOptionalObjectInput(
        map['scheduledSplitsConfig'],
        LaunchScheduledSplitsConfig.fromMap,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      statusReason: pulumi.decodeOptionalInput(
        map['statusReason'],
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
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
