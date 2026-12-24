// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_group.dart';
import 'launch_metric_monitor.dart';
import 'launch_scheduled_splits_config.dart';

/// {@template pulumi_evidently_launch_launch_args_doc}
/// The set of arguments for Launch.
/// {@endtemplate}
/// {@macro pulumi_evidently_launch_launch_args_doc}
class const LaunchArgs({
  /// Specifies the description of the launch.
  final pulumi.Input<String?>? description,

  /// One or up to five blocks that contain the feature and variations that are to be used for the launch. Detailed below.
  required final pulumi.Input<List<LaunchGroup>> groups,

  /// One or up to three blocks that define the metrics that will be used to monitor the launch performance. Detailed below.
  final pulumi.Input<List<LaunchMetricMonitor>?>? metricMonitors,

  /// The name for the new launch. Minimum length of `1`. Maximum length of `127`.
  final pulumi.Input<String?>? name,

  /// The name or ARN of the project that is to contain the new launch.
  required final pulumi.Input<String> project,

  /// When Evidently assigns a particular user session to a launch, it must use a randomization ID to determine which variation the user session is served. This randomization ID is a combination of the entity ID and randomizationSalt. If you omit randomizationSalt, Evidently uses the launch name as the randomizationSalt.
  final pulumi.Input<String?>? randomizationSalt,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A block that defines the traffic allocation percentages among the feature variations during each step of the launch. Detailed below.
  final pulumi.Input<LaunchScheduledSplitsConfig?>? scheduledSplitsConfig,

  /// Tags to apply to the launch. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'groups':
          pulumi.Input.mapInputValue<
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
      'project': project,
      'randomizationSalt': ?randomizationSalt,
      'region': ?region,
      'scheduledSplitsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LaunchScheduledSplitsConfig,
            Map<String, dynamic>
          >(scheduledSplitsConfig, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      groups: pulumi.decodeInput(
        map['groups'],
        (value) => pulumi.decodeObjectList(value, LaunchGroup.fromMap),
      ),
      metricMonitors: pulumi.decodeOptionalInput(
        map['metricMonitors'],
        (value) => pulumi.decodeObjectList(value, LaunchMetricMonitor.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeInput(map['project'], pulumi.decodeString),
      randomizationSalt: pulumi.decodeOptionalInput(
        map['randomizationSalt'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scheduledSplitsConfig: pulumi.decodeOptionalObjectInput(
        map['scheduledSplitsConfig'],
        LaunchScheduledSplitsConfig.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
