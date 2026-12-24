// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Recovery plan Automation runbook action details.
class const RecoveryPlanAutomationRunbookActionDetailsResponse({
  /// The fabric location.
  required final pulumi.Input<String> fabricLocation,

  /// Gets the type of action details (see RecoveryPlanActionDetailsTypes enum for possible values).
  /// Expected value is 'AutomationRunbookActionDetails'.
  required final pulumi.Input<String> instanceType,

  /// The runbook ARM Id.
  final pulumi.Input<String?>? runbookId,

  /// The runbook timeout.
  final pulumi.Input<String?>? timeout,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'fabricLocation': fabricLocation,
      'instanceType': instanceType,
      'runbookId': ?runbookId,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      fabricLocation: pulumi.decodeInput(
        map['fabricLocation'],
        pulumi.decodeString,
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      runbookId: pulumi.decodeOptionalInput(
        map['runbookId'],
        pulumi.decodeString,
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
