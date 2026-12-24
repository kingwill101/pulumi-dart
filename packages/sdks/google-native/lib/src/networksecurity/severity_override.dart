// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'severity_override_action.dart';
import 'severity_override_severity.dart';

/// Defines what action to take for a specific severity match.
class const SeverityOverride({
  /// Threat action override.
  required final pulumi.Input<SeverityOverrideAction> action,

  /// Severity level to match.
  required final pulumi.Input<SeverityOverrideSeverity> severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': pulumi.Input.mapInputValue<SeverityOverrideAction, String>(
        action,
        (value) => value.wireValue,
      ),
      'severity': pulumi.Input.mapInputValue<SeverityOverrideSeverity, String>(
        severity,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeEnumInput(
        map['action'],
        SeverityOverrideAction.fromValue,
      ),
      severity: pulumi.decodeEnumInput(
        map['severity'],
        SeverityOverrideSeverity.fromValue,
      ),
    );
  }
}
