// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_event_trigger_config_scale_rule.dart';

class const JobEventTriggerConfigScale({
  /// Maximum number of job executions that are created for a trigger.
  final pulumi.Input<int?>? maxExecutions,

  /// Minimum number of job executions that are created for a trigger.
  final pulumi.Input<int?>? minExecutions,

  /// Interval to check each event source in seconds.
  final pulumi.Input<int?>? pollingIntervalInSeconds,

  /// A `rules` block as defined below.
  final pulumi.Input<List<JobEventTriggerConfigScaleRule>?>? rules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxExecutions': ?maxExecutions,
      'minExecutions': ?minExecutions,
      'pollingIntervalInSeconds': ?pollingIntervalInSeconds,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobEventTriggerConfigScaleRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<
                  JobEventTriggerConfigScaleRule,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxExecutions: pulumi.decodeOptionalInput(
        map['maxExecutions'],
        pulumi.decodeInt,
      ),
      minExecutions: pulumi.decodeOptionalInput(
        map['minExecutions'],
        pulumi.decodeInt,
      ),
      pollingIntervalInSeconds: pulumi.decodeOptionalInput(
        map['pollingIntervalInSeconds'],
        pulumi.decodeInt,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(
          value,
          JobEventTriggerConfigScaleRule.fromMap,
        ),
      ),
    );
  }
}
