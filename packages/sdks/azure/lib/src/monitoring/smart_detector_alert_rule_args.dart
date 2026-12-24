// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'smart_detector_alert_rule_action_group.dart';

/// {@template pulumi_monitoring_smart_detector_alert_rule_smart_detector_alert_rule_args_doc}
/// The set of arguments for SmartDetectorAlertRule.
/// {@endtemplate}
/// {@macro pulumi_monitoring_smart_detector_alert_rule_smart_detector_alert_rule_args_doc}
class const SmartDetectorAlertRuleArgs({
  /// An `actionGroup` block as defined below.
  required final pulumi.Input<SmartDetectorAlertRuleActionGroup> actionGroup,

  /// Specifies a description for the Smart Detector Alert Rule.
  final pulumi.Input<String?>? description,

  /// Specifies the Built-In Smart Detector type that this alert rule will use. Currently the only possible values are `FailureAnomaliesDetector`, `RequestPerformanceDegradationDetector`, `DependencyPerformanceDegradationDetector`, `ExceptionVolumeChangedDetector`, `TraceSeverityDetector`, `MemoryLeakDetector`.
  required final pulumi.Input<String> detectorType,

  /// Is the Smart Detector Alert Rule enabled? Defaults to `true`.
  final pulumi.Input<bool?>? enabled,

  /// Specifies the frequency of this Smart Detector Alert Rule in ISO8601 format.
  required final pulumi.Input<String> frequency,

  /// Specifies the name of the Monitor Smart Detector Alert Rule. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies the name of the resource group in which the Monitor Smart Detector Alert Rule should exist. Changing this forces a new resource to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the scopes of this Smart Detector Alert Rule.
  required final pulumi.Input<List<String>> scopeResourceIds,

  /// Specifies the severity of this Smart Detector Alert Rule. Possible values are `Sev0`, `Sev1`, `Sev2`, `Sev3` or `Sev4`.
  required final pulumi.Input<String> severity,

  /// A mapping of tags to assign to the resource.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Specifies the duration (in ISO8601 format) to wait before notifying on the alert rule again.
  final pulumi.Input<String?>? throttlingDuration,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'actionGroup':
          pulumi.Input.mapInputValue<
            SmartDetectorAlertRuleActionGroup,
            Map<String, dynamic>
          >(actionGroup, (value) => value.toMap()),
      'description': ?description,
      'detectorType': detectorType,
      'enabled': ?enabled,
      'frequency': frequency,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'scopeResourceIds': scopeResourceIds,
      'severity': severity,
      'tags': ?tags,
      'throttlingDuration': ?throttlingDuration,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      actionGroup: pulumi.decodeObjectInput(
        map['actionGroup'],
        SmartDetectorAlertRuleActionGroup.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      detectorType: pulumi.decodeInput(
        map['detectorType'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      frequency: pulumi.decodeInput(map['frequency'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeResourceIds: pulumi.decodeInput(
        map['scopeResourceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      severity: pulumi.decodeInput(map['severity'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      throttlingDuration: pulumi.decodeOptionalInput(
        map['throttlingDuration'],
        pulumi.decodeString,
      ),
    );
  }
}
