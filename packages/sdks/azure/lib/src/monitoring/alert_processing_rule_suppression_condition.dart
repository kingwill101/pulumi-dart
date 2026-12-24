// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_processing_rule_suppression_condition_alert_context.dart';
import 'alert_processing_rule_suppression_condition_alert_rule_id.dart';
import 'alert_processing_rule_suppression_condition_alert_rule_name.dart';
import 'alert_processing_rule_suppression_condition_description.dart';
import 'alert_processing_rule_suppression_condition_monitor_condition.dart';
import 'alert_processing_rule_suppression_condition_monitor_service.dart';
import 'alert_processing_rule_suppression_condition_severity.dart';
import 'alert_processing_rule_suppression_condition_signal_type.dart';
import 'alert_processing_rule_suppression_condition_target_resource.dart';
import 'alert_processing_rule_suppression_condition_target_resource_group.dart';
import 'alert_processing_rule_suppression_condition_target_resource_type.dart';

class const AlertProcessingRuleSuppressionCondition({
  /// A `alertContext` block as defined above.
  final pulumi.Input<AlertProcessingRuleSuppressionConditionAlertContext?>?
  alertContext,

  /// A `alertRuleId` block as defined above.
  final pulumi.Input<AlertProcessingRuleSuppressionConditionAlertRuleId?>?
  alertRuleId,

  /// A `alertRuleName` block as defined above.
  final pulumi.Input<AlertProcessingRuleSuppressionConditionAlertRuleName?>?
  alertRuleName,

  /// A `description` block as defined below.
  final pulumi.Input<AlertProcessingRuleSuppressionConditionDescription?>?
  description,

  /// A `monitorCondition` block as defined below.
  final pulumi.Input<AlertProcessingRuleSuppressionConditionMonitorCondition?>?
  monitorCondition,

  /// A `monitorService` block as defined below.
  final pulumi.Input<AlertProcessingRuleSuppressionConditionMonitorService?>?
  monitorService,

  /// A `severity` block as defined below.
  final pulumi.Input<AlertProcessingRuleSuppressionConditionSeverity?>?
  severity,

  /// A `signalType` block as defined below.
  final pulumi.Input<AlertProcessingRuleSuppressionConditionSignalType?>?
  signalType,

  /// A `targetResource` block as defined below.
  final pulumi.Input<AlertProcessingRuleSuppressionConditionTargetResource?>?
  targetResource,

  /// A `targetResourceGroup` block as defined below.
  final pulumi.Input<
    AlertProcessingRuleSuppressionConditionTargetResourceGroup?
  >?
  targetResourceGroup,

  /// A `targetResourceType` block as defined below.
  final pulumi.Input<
    AlertProcessingRuleSuppressionConditionTargetResourceType?
  >?
  targetResourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertContext':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleSuppressionConditionAlertContext,
            Map<String, dynamic>
          >(alertContext, (value) => value.toMap()),
      'alertRuleId':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleSuppressionConditionAlertRuleId,
            Map<String, dynamic>
          >(alertRuleId, (value) => value.toMap()),
      'alertRuleName':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleSuppressionConditionAlertRuleName,
            Map<String, dynamic>
          >(alertRuleName, (value) => value.toMap()),
      'description':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleSuppressionConditionDescription,
            Map<String, dynamic>
          >(description, (value) => value.toMap()),
      'monitorCondition':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleSuppressionConditionMonitorCondition,
            Map<String, dynamic>
          >(monitorCondition, (value) => value.toMap()),
      'monitorService':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleSuppressionConditionMonitorService,
            Map<String, dynamic>
          >(monitorService, (value) => value.toMap()),
      'severity':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleSuppressionConditionSeverity,
            Map<String, dynamic>
          >(severity, (value) => value.toMap()),
      'signalType':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleSuppressionConditionSignalType,
            Map<String, dynamic>
          >(signalType, (value) => value.toMap()),
      'targetResource':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleSuppressionConditionTargetResource,
            Map<String, dynamic>
          >(targetResource, (value) => value.toMap()),
      'targetResourceGroup':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleSuppressionConditionTargetResourceGroup,
            Map<String, dynamic>
          >(targetResourceGroup, (value) => value.toMap()),
      'targetResourceType':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleSuppressionConditionTargetResourceType,
            Map<String, dynamic>
          >(targetResourceType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertContext: pulumi.decodeOptionalObjectInput(
        map['alertContext'],
        AlertProcessingRuleSuppressionConditionAlertContext.fromMap,
      ),
      alertRuleId: pulumi.decodeOptionalObjectInput(
        map['alertRuleId'],
        AlertProcessingRuleSuppressionConditionAlertRuleId.fromMap,
      ),
      alertRuleName: pulumi.decodeOptionalObjectInput(
        map['alertRuleName'],
        AlertProcessingRuleSuppressionConditionAlertRuleName.fromMap,
      ),
      description: pulumi.decodeOptionalObjectInput(
        map['description'],
        AlertProcessingRuleSuppressionConditionDescription.fromMap,
      ),
      monitorCondition: pulumi.decodeOptionalObjectInput(
        map['monitorCondition'],
        AlertProcessingRuleSuppressionConditionMonitorCondition.fromMap,
      ),
      monitorService: pulumi.decodeOptionalObjectInput(
        map['monitorService'],
        AlertProcessingRuleSuppressionConditionMonitorService.fromMap,
      ),
      severity: pulumi.decodeOptionalObjectInput(
        map['severity'],
        AlertProcessingRuleSuppressionConditionSeverity.fromMap,
      ),
      signalType: pulumi.decodeOptionalObjectInput(
        map['signalType'],
        AlertProcessingRuleSuppressionConditionSignalType.fromMap,
      ),
      targetResource: pulumi.decodeOptionalObjectInput(
        map['targetResource'],
        AlertProcessingRuleSuppressionConditionTargetResource.fromMap,
      ),
      targetResourceGroup: pulumi.decodeOptionalObjectInput(
        map['targetResourceGroup'],
        AlertProcessingRuleSuppressionConditionTargetResourceGroup.fromMap,
      ),
      targetResourceType: pulumi.decodeOptionalObjectInput(
        map['targetResourceType'],
        AlertProcessingRuleSuppressionConditionTargetResourceType.fromMap,
      ),
    );
  }
}
