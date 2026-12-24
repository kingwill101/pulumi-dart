// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'autoscale_setting_profile_rule_metric_trigger.dart';
import 'autoscale_setting_profile_rule_scale_action.dart';

class const AutoscaleSettingProfileRule({
  /// A `metricTrigger` block as defined below.
  required final pulumi.Input<AutoscaleSettingProfileRuleMetricTrigger>
  metricTrigger,

  /// A `scaleAction` block as defined below.
  required final pulumi.Input<AutoscaleSettingProfileRuleScaleAction>
  scaleAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricTrigger':
          pulumi.Input.mapInputValue<
            AutoscaleSettingProfileRuleMetricTrigger,
            Map<String, dynamic>
          >(metricTrigger, (value) => value.toMap()),
      'scaleAction':
          pulumi.Input.mapInputValue<
            AutoscaleSettingProfileRuleScaleAction,
            Map<String, dynamic>
          >(scaleAction, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricTrigger: pulumi.decodeObjectInput(
        map['metricTrigger'],
        AutoscaleSettingProfileRuleMetricTrigger.fromMap,
      ),
      scaleAction: pulumi.decodeObjectInput(
        map['scaleAction'],
        AutoscaleSettingProfileRuleScaleAction.fromMap,
      ),
    );
  }
}
