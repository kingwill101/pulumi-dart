// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'metric_trigger.dart';
import 'scale_action.dart';

/// A rule that provide the triggers and parameters for the scaling action.
class const ScaleRule({
  /// the trigger that results in a scaling action.
  required final pulumi.Input<MetricTrigger> metricTrigger,

  /// the parameters for the scaling action.
  required final pulumi.Input<ScaleAction> scaleAction,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'metricTrigger':
          pulumi.Input.mapInputValue<MetricTrigger, Map<String, dynamic>>(
            metricTrigger,
            (value) => value.toMap(),
          ),
      'scaleAction':
          pulumi.Input.mapInputValue<ScaleAction, Map<String, dynamic>>(
            scaleAction,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      metricTrigger: pulumi.decodeObjectInput(
        map['metricTrigger'],
        MetricTrigger.fromMap,
      ),
      scaleAction: pulumi.decodeObjectInput(
        map['scaleAction'],
        ScaleAction.fromMap,
      ),
    );
  }
}
