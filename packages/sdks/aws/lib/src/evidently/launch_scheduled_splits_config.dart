// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'launch_scheduled_splits_config_step.dart';

class const LaunchScheduledSplitsConfig({
  /// One or up to six blocks that define the traffic allocation percentages among the feature variations during each step of the launch. This also defines the start time of each step. Detailed below.
  required final pulumi.Input<List<LaunchScheduledSplitsConfigStep>> steps,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'steps':
          pulumi.Input.mapInputValue<
            List<LaunchScheduledSplitsConfigStep>,
            List<Map<String, dynamic>>
          >(
            steps,
            (value) =>
                pulumi.Input.encodeList<
                  LaunchScheduledSplitsConfigStep,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      steps: pulumi.decodeInput(
        map['steps'],
        (value) => pulumi.decodeObjectList(
          value,
          LaunchScheduledSplitsConfigStep.fromMap,
        ),
      ),
    );
  }
}
