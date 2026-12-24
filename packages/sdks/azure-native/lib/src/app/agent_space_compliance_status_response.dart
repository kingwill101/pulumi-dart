// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Compliance status of the Agent Space
class const AgentSpaceComplianceStatusResponse({
  /// List of compliance issues found in the Agent Space
  required final pulumi.Input<List<String>> complianceIssues,

  /// Indicates whether the Agent Space is compliant
  required final pulumi.Input<bool> isCompliant,

  /// Timestamp of the last compliance check
  required final pulumi.Input<String> lastComplianceCheck,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'complianceIssues': complianceIssues,
      'isCompliant': isCompliant,
      'lastComplianceCheck': lastComplianceCheck,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      complianceIssues: pulumi.decodeInput(
        map['complianceIssues'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      isCompliant: pulumi.decodeInput(map['isCompliant'], pulumi.decodeBool),
      lastComplianceCheck: pulumi.decodeInput(
        map['lastComplianceCheck'],
        pulumi.decodeString,
      ),
    );
  }
}
