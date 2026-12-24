// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_rule_telemetry_rule.dart';

class const AlertRule({
  /// Rule that evaluates a telemetry query. See below.
  required final pulumi.Input<AlertRuleTelemetryRule> telemetryRule,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'telemetryRule':
          pulumi.Input.mapInputValue<
            AlertRuleTelemetryRule,
            Map<String, dynamic>
          >(telemetryRule, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      telemetryRule: pulumi.decodeObjectInput(
        map['telemetryRule'],
        AlertRuleTelemetryRule.fromMap,
      ),
    );
  }
}
