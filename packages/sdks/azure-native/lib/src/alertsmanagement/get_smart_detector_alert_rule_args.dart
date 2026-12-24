// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_alertsmanagement_get_smart_detector_alert_rule_args_doc}
/// Arguments for getSmartDetectorAlertRule.
/// {@endtemplate}
/// {@macro pulumi_alertsmanagement_get_smart_detector_alert_rule_args_doc}
class const GetSmartDetectorAlertRuleArgs({
  /// The name of the alert rule.
  required final pulumi.Input<String> alertRuleName,

  /// Indicates if Smart Detector should be expanded.
  final pulumi.Input<bool?>? expandDetector,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertRuleName': alertRuleName,
      'expandDetector': ?expandDetector,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertRuleName: pulumi.decodeInput(
        map['alertRuleName'],
        pulumi.decodeString,
      ),
      expandDetector: pulumi.decodeOptionalInput(
        map['expandDetector'],
        pulumi.decodeBool,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
