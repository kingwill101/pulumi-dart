// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'alert_processing_rule_action_group_condition_alert_context.dart';
import 'alert_processing_rule_action_group_condition_alert_rule_id.dart';
import 'alert_processing_rule_action_group_condition_alert_rule_name.dart';
import 'alert_processing_rule_action_group_condition_description.dart';
import 'alert_processing_rule_action_group_condition_monitor_condition.dart';
import 'alert_processing_rule_action_group_condition_monitor_service.dart';
import 'alert_processing_rule_action_group_condition_severity.dart';
import 'alert_processing_rule_action_group_condition_signal_type.dart';
import 'alert_processing_rule_action_group_condition_target_resource.dart';
import 'alert_processing_rule_action_group_condition_target_resource_group.dart';
import 'alert_processing_rule_action_group_condition_target_resource_type.dart';

class const AlertProcessingRuleActionGroupCondition({
  /// A `alertContext` block as defined above.
  final pulumi.Input<AlertProcessingRuleActionGroupConditionAlertContext?>?
  alertContext,

  /// A `alertRuleId` block as defined above.
  final pulumi.Input<AlertProcessingRuleActionGroupConditionAlertRuleId?>?
  alertRuleId,

  /// A `alertRuleName` block as defined above.
  final pulumi.Input<AlertProcessingRuleActionGroupConditionAlertRuleName?>?
  alertRuleName,

  /// A `description` block as defined below.
  final pulumi.Input<AlertProcessingRuleActionGroupConditionDescription?>?
  description,

  /// A `monitorCondition` block as defined below.
  final pulumi.Input<AlertProcessingRuleActionGroupConditionMonitorCondition?>?
  monitorCondition,

  /// A `monitorService` block as defined below.
  final pulumi.Input<AlertProcessingRuleActionGroupConditionMonitorService?>?
  monitorService,

  /// A `severity` block as defined below.
  final pulumi.Input<AlertProcessingRuleActionGroupConditionSeverity?>?
  severity,

  /// A `signalType` block as defined below.
  final pulumi.Input<AlertProcessingRuleActionGroupConditionSignalType?>?
  signalType,

  /// A `targetResource` block as defined below.
  final pulumi.Input<AlertProcessingRuleActionGroupConditionTargetResource?>?
  targetResource,

  /// A `targetResourceGroup` block as defined below.
  final pulumi.Input<
    AlertProcessingRuleActionGroupConditionTargetResourceGroup?
  >?
  targetResourceGroup,

  /// A `targetResourceType` block as defined below.
  ///
  /// &gt; **Note:** At least one of the `alertContext`, `alertRuleId`, `alertRuleName`, `description`, `monitorCondition`, `monitorService`, `severity`, `signalType`, `targetResource`, `targetResourceGroup`, `targetResourceType` must be specified.
  final pulumi.Input<
    AlertProcessingRuleActionGroupConditionTargetResourceType?
  >?
  targetResourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertContext':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupConditionAlertContext,
            Map<String, dynamic>
          >(alertContext, (value) => value.toMap()),
      'alertRuleId':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupConditionAlertRuleId,
            Map<String, dynamic>
          >(alertRuleId, (value) => value.toMap()),
      'alertRuleName':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupConditionAlertRuleName,
            Map<String, dynamic>
          >(alertRuleName, (value) => value.toMap()),
      'description':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupConditionDescription,
            Map<String, dynamic>
          >(description, (value) => value.toMap()),
      'monitorCondition':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupConditionMonitorCondition,
            Map<String, dynamic>
          >(monitorCondition, (value) => value.toMap()),
      'monitorService':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupConditionMonitorService,
            Map<String, dynamic>
          >(monitorService, (value) => value.toMap()),
      'severity':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupConditionSeverity,
            Map<String, dynamic>
          >(severity, (value) => value.toMap()),
      'signalType':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupConditionSignalType,
            Map<String, dynamic>
          >(signalType, (value) => value.toMap()),
      'targetResource':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupConditionTargetResource,
            Map<String, dynamic>
          >(targetResource, (value) => value.toMap()),
      'targetResourceGroup':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupConditionTargetResourceGroup,
            Map<String, dynamic>
          >(targetResourceGroup, (value) => value.toMap()),
      'targetResourceType':
          ?pulumi.Input.mapOptionalInputValue<
            AlertProcessingRuleActionGroupConditionTargetResourceType,
            Map<String, dynamic>
          >(targetResourceType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertContext: pulumi.decodeOptionalObjectInput(
        map['alertContext'],
        AlertProcessingRuleActionGroupConditionAlertContext.fromMap,
      ),
      alertRuleId: pulumi.decodeOptionalObjectInput(
        map['alertRuleId'],
        AlertProcessingRuleActionGroupConditionAlertRuleId.fromMap,
      ),
      alertRuleName: pulumi.decodeOptionalObjectInput(
        map['alertRuleName'],
        AlertProcessingRuleActionGroupConditionAlertRuleName.fromMap,
      ),
      description: pulumi.decodeOptionalObjectInput(
        map['description'],
        AlertProcessingRuleActionGroupConditionDescription.fromMap,
      ),
      monitorCondition: pulumi.decodeOptionalObjectInput(
        map['monitorCondition'],
        AlertProcessingRuleActionGroupConditionMonitorCondition.fromMap,
      ),
      monitorService: pulumi.decodeOptionalObjectInput(
        map['monitorService'],
        AlertProcessingRuleActionGroupConditionMonitorService.fromMap,
      ),
      severity: pulumi.decodeOptionalObjectInput(
        map['severity'],
        AlertProcessingRuleActionGroupConditionSeverity.fromMap,
      ),
      signalType: pulumi.decodeOptionalObjectInput(
        map['signalType'],
        AlertProcessingRuleActionGroupConditionSignalType.fromMap,
      ),
      targetResource: pulumi.decodeOptionalObjectInput(
        map['targetResource'],
        AlertProcessingRuleActionGroupConditionTargetResource.fromMap,
      ),
      targetResourceGroup: pulumi.decodeOptionalObjectInput(
        map['targetResourceGroup'],
        AlertProcessingRuleActionGroupConditionTargetResourceGroup.fromMap,
      ),
      targetResourceType: pulumi.decodeOptionalObjectInput(
        map['targetResourceType'],
        AlertProcessingRuleActionGroupConditionTargetResourceType.fromMap,
      ),
    );
  }
}
