// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'job_scale_rule.dart';

/// Scaling configurations for event driven jobs.
class JobScale {
  /// Maximum number of job executions that are created for a trigger, default 100.
  final pulumi.Input<int?>? maxExecutions;

  /// Minimum number of job executions that are created for a trigger, default 0
  final pulumi.Input<int?>? minExecutions;

  /// Interval to check each event source in seconds. Defaults to 30s
  final pulumi.Input<int?>? pollingInterval;

  /// Scaling rules.
  final pulumi.Input<List<JobScaleRule>?>? rules;

  /// Creates a new [JobScale].
  /// [maxExecutions] Maximum number of job executions that are created for a trigger, default 100.
  /// [minExecutions] Minimum number of job executions that are created for a trigger, default 0
  /// [pollingInterval] Interval to check each event source in seconds. Defaults to 30s
  /// [rules] Scaling rules.
  new({
    pulumi.Input<int?>? maxExecutions,
    pulumi.Input<int?>? minExecutions,
    this.pollingInterval,
    this.rules,
  }) : maxExecutions = maxExecutions ?? pulumi.Input.fromValue(100),
       minExecutions = minExecutions ?? pulumi.Input.fromValue(0);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxExecutions': ?maxExecutions,
      'minExecutions': ?minExecutions,
      'pollingInterval': ?pollingInterval,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<JobScaleRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) =>
                pulumi.Input.encodeList<JobScaleRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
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
      pollingInterval: pulumi.decodeOptionalInput(
        map['pollingInterval'],
        pulumi.decodeInt,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, JobScaleRule.fromMap),
      ),
    );
  }
}
