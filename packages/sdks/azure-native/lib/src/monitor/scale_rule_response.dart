// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_trigger_response.dart';
import 'scale_action_response.dart';

/// A rule that provide the triggers and parameters for the scaling action.
class const ScaleRuleResponse({
  /// the trigger that results in a scaling action.
  required final pulumi.Input<MetricTriggerResponse> metricTrigger,

  /// the parameters for the scaling action.
  required final pulumi.Input<ScaleActionResponse> scaleAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricTrigger':
          pulumi.Input.mapInputValue<
            MetricTriggerResponse,
            Map<String, dynamic>
          >(metricTrigger, (value) => value.toMap()),
      'scaleAction':
          pulumi.Input.mapInputValue<ScaleActionResponse, Map<String, dynamic>>(
            scaleAction,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricTrigger: pulumi.decodeObjectInput(
        map['metricTrigger'],
        MetricTriggerResponse.fromMap,
      ),
      scaleAction: pulumi.decodeObjectInput(
        map['scaleAction'],
        ScaleActionResponse.fromMap,
      ),
    );
  }
}
