// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;
import 'alert_rule_telemetry_rule.dart';

class AlertRule {
  /// Rule that evaluates a telemetry query. See below.
  final pulumi.Input<AlertRuleTelemetryRule> telemetryRule;

  /// Creates a new [AlertRule].
  /// [telemetryRule] Rule that evaluates a telemetry query. See below.
  const AlertRule({
    required this.telemetryRule,
  });

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'telemetryRule': pulumi.Input.mapInputValue<AlertRuleTelemetryRule, Map<String, dynamic>>(telemetryRule, (value) => value.toMap()),
    };
  }

  factory AlertRule.fromMap(Map<String, dynamic> map) {
    return AlertRule(
      telemetryRule: pulumi.Input.fromValue(AlertRuleTelemetryRule.fromMap((map['telemetryRule']! as Map).cast<String, dynamic>())),
    );
  }
}
