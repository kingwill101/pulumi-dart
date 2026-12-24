// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_scheduled_splits_config_step_segment_override.dart';

class const LaunchScheduledSplitsConfigStep({
  /// The traffic allocation percentages among the feature variations during one step of a launch. This is a set of key-value pairs. The keys are variation names. The values represent the percentage of traffic to allocate to that variation during this step. For more information, refer to the [AWS documentation for ScheduledSplitConfig groupWeights](https://docs.aws.amazon.com/cloudwatchevidently/latest/APIReference/API_ScheduledSplitConfig.html).
  required final pulumi.Input<Map<String, int>> groupWeights,

  /// One or up to six blocks that specify different traffic splits for one or more audience segments. A segment is a portion of your audience that share one or more characteristics. Examples could be Chrome browser users, users in Europe, or Firefox browser users in Europe who also fit other criteria that your application collects, such as age. Detailed below.
  final pulumi.Input<List<LaunchScheduledSplitsConfigStepSegmentOverride>?>?
  segmentOverrides,

  /// Specifies the date and time that this step of the launch starts.
  required final pulumi.Input<String> startTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'groupWeights': groupWeights,
      'segmentOverrides':
          ?pulumi.Input.mapOptionalInputValue<
            List<LaunchScheduledSplitsConfigStepSegmentOverride>,
            List<Map<String, dynamic>>
          >(
            segmentOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  LaunchScheduledSplitsConfigStepSegmentOverride,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'startTime': startTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      groupWeights: pulumi.decodeInput(
        map['groupWeights'],
        (value) => pulumi.decodeMap(value, pulumi.decodeInt),
      ),
      segmentOverrides: pulumi.decodeOptionalInput(
        map['segmentOverrides'],
        (value) => pulumi.decodeObjectList(
          value,
          LaunchScheduledSplitsConfigStepSegmentOverride.fromMap,
        ),
      ),
      startTime: pulumi.decodeInput(map['startTime'], pulumi.decodeString),
    );
  }
}
