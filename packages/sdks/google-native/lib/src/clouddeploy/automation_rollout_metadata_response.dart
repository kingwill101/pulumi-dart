// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// AutomationRolloutMetadata contains Automation-related actions that were performed on a rollout.
class const AutomationRolloutMetadataResponse({
  /// The IDs of the AutomationRuns initiated by an advance rollout rule.
  required final pulumi.Input<List<String>> advanceAutomationRuns,

  /// The ID of the AutomationRun initiated by a promote release rule.
  required final pulumi.Input<String> promoteAutomationRun,

  /// The IDs of the AutomationRuns initiated by a repair rollout rule.
  required final pulumi.Input<List<String>> repairAutomationRuns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'advanceAutomationRuns': advanceAutomationRuns,
      'promoteAutomationRun': promoteAutomationRun,
      'repairAutomationRuns': repairAutomationRuns,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      advanceAutomationRuns: pulumi.decodeInput(
        map['advanceAutomationRuns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      promoteAutomationRun: pulumi.decodeInput(
        map['promoteAutomationRun'],
        pulumi.decodeString,
      ),
      repairAutomationRuns: pulumi.decodeInput(
        map['repairAutomationRuns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
