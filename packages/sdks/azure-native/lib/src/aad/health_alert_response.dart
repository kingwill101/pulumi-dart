// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Health Alert Description
class const HealthAlertResponse({
  /// Health Alert Id
  required final pulumi.Input<String> id,

  /// Health Alert Issue
  required final pulumi.Input<String> issue,

  /// Health Alert Last Detected DateTime
  required final pulumi.Input<String> lastDetected,

  /// Health Alert Name
  required final pulumi.Input<String> name,

  /// Health Alert Raised DateTime
  required final pulumi.Input<String> raised,

  /// Health Alert TSG Link
  required final pulumi.Input<String> resolutionUri,

  /// Health Alert Severity
  required final pulumi.Input<String> severity,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'issue': issue,
      'lastDetected': lastDetected,
      'name': name,
      'raised': raised,
      'resolutionUri': resolutionUri,
      'severity': severity,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      issue: pulumi.decodeInput(map['issue'], pulumi.decodeString),
      lastDetected: pulumi.decodeInput(
        map['lastDetected'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      raised: pulumi.decodeInput(map['raised'], pulumi.decodeString),
      resolutionUri: pulumi.decodeInput(
        map['resolutionUri'],
        pulumi.decodeString,
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
    );
  }
}
