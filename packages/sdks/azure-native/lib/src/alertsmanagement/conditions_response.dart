// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_response.dart';

/// Conditions in alert instance to be matched for a given action rule. Default value is all. Multiple values could be provided with comma separation.
class const ConditionsResponse({
  /// filter alerts by alert context (payload)
  final pulumi.Input<ConditionResponse?>? alertContext,

  /// filter alerts by alert rule id
  final pulumi.Input<ConditionResponse?>? alertRuleId,

  /// filter alerts by alert rule name
  final pulumi.Input<ConditionResponse?>? alertRuleName,

  /// filter alerts by alert rule description
  final pulumi.Input<ConditionResponse?>? description,

  /// filter alerts by monitor condition
  final pulumi.Input<ConditionResponse?>? monitorCondition,

  /// filter alerts by monitor service
  final pulumi.Input<ConditionResponse?>? monitorService,

  /// filter alerts by severity
  final pulumi.Input<ConditionResponse?>? severity,

  /// filter alerts by target resource type
  final pulumi.Input<ConditionResponse?>? targetResourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertContext':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionResponse,
            Map<String, dynamic>
          >(alertContext, (value) => value.toMap()),
      'alertRuleId':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionResponse,
            Map<String, dynamic>
          >(alertRuleId, (value) => value.toMap()),
      'alertRuleName':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionResponse,
            Map<String, dynamic>
          >(alertRuleName, (value) => value.toMap()),
      'description':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionResponse,
            Map<String, dynamic>
          >(description, (value) => value.toMap()),
      'monitorCondition':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionResponse,
            Map<String, dynamic>
          >(monitorCondition, (value) => value.toMap()),
      'monitorService':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionResponse,
            Map<String, dynamic>
          >(monitorService, (value) => value.toMap()),
      'severity':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionResponse,
            Map<String, dynamic>
          >(severity, (value) => value.toMap()),
      'targetResourceType':
          ?pulumi.Input.mapOptionalInputValue<
            ConditionResponse,
            Map<String, dynamic>
          >(targetResourceType, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertContext: pulumi.decodeOptionalObjectInput(
        map['alertContext'],
        ConditionResponse.fromMap,
      ),
      alertRuleId: pulumi.decodeOptionalObjectInput(
        map['alertRuleId'],
        ConditionResponse.fromMap,
      ),
      alertRuleName: pulumi.decodeOptionalObjectInput(
        map['alertRuleName'],
        ConditionResponse.fromMap,
      ),
      description: pulumi.decodeOptionalObjectInput(
        map['description'],
        ConditionResponse.fromMap,
      ),
      monitorCondition: pulumi.decodeOptionalObjectInput(
        map['monitorCondition'],
        ConditionResponse.fromMap,
      ),
      monitorService: pulumi.decodeOptionalObjectInput(
        map['monitorService'],
        ConditionResponse.fromMap,
      ),
      severity: pulumi.decodeOptionalObjectInput(
        map['severity'],
        ConditionResponse.fromMap,
      ),
      targetResourceType: pulumi.decodeOptionalObjectInput(
        map['targetResourceType'],
        ConditionResponse.fromMap,
      ),
    );
  }
}
