// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'severity_override_response.dart';
import 'threat_override_response.dart';

/// ThreatPreventionProfile defines an action for specific threat signatures or severity levels.
class const ThreatPreventionProfileResponse({
  /// Optional. Configuration for overriding threats actions by severity match.
  required final pulumi.Input<List<SeverityOverrideResponse>> severityOverrides,

  /// Optional. Configuration for overriding threats actions by threat_id match. If a threat is matched both by configuration provided in severity_overrides and threat_overrides, the threat_overrides action is applied.
  required final pulumi.Input<List<ThreatOverrideResponse>> threatOverrides,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'severityOverrides':
          pulumi.Input.mapInputValue<
            List<SeverityOverrideResponse>,
            List<Map<String, dynamic>>
          >(
            severityOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  SeverityOverrideResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'threatOverrides':
          pulumi.Input.mapInputValue<
            List<ThreatOverrideResponse>,
            List<Map<String, dynamic>>
          >(
            threatOverrides,
            (value) =>
                pulumi.Input.encodeList<
                  ThreatOverrideResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      severityOverrides: pulumi.decodeInput(
        map['severityOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, SeverityOverrideResponse.fromMap),
      ),
      threatOverrides: pulumi.decodeInput(
        map['threatOverrides'],
        (value) =>
            pulumi.decodeObjectList(value, ThreatOverrideResponse.fromMap),
      ),
    );
  }
}
