// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition.dart';

/// Conditions in alert instance to be matched for a given action rule. Default value is all. Multiple values could be provided with comma separation.
class const Conditions({
  /// filter alerts by alert context (payload)
  final pulumi.Input<Condition?>? alertContext,

  /// filter alerts by alert rule id
  final pulumi.Input<Condition?>? alertRuleId,

  /// filter alerts by alert rule name
  final pulumi.Input<Condition?>? alertRuleName,

  /// filter alerts by alert rule description
  final pulumi.Input<Condition?>? description,

  /// filter alerts by monitor condition
  final pulumi.Input<Condition?>? monitorCondition,

  /// filter alerts by monitor service
  final pulumi.Input<Condition?>? monitorService,

  /// filter alerts by severity
  final pulumi.Input<Condition?>? severity,

  /// filter alerts by target resource type
  final pulumi.Input<Condition?>? targetResourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertContext':
          ?pulumi.Input.mapOptionalInputValue<Condition, Map<String, dynamic>>(
            alertContext,
            (value) => value.toMap(),
          ),
      'alertRuleId':
          ?pulumi.Input.mapOptionalInputValue<Condition, Map<String, dynamic>>(
            alertRuleId,
            (value) => value.toMap(),
          ),
      'alertRuleName':
          ?pulumi.Input.mapOptionalInputValue<Condition, Map<String, dynamic>>(
            alertRuleName,
            (value) => value.toMap(),
          ),
      'description':
          ?pulumi.Input.mapOptionalInputValue<Condition, Map<String, dynamic>>(
            description,
            (value) => value.toMap(),
          ),
      'monitorCondition':
          ?pulumi.Input.mapOptionalInputValue<Condition, Map<String, dynamic>>(
            monitorCondition,
            (value) => value.toMap(),
          ),
      'monitorService':
          ?pulumi.Input.mapOptionalInputValue<Condition, Map<String, dynamic>>(
            monitorService,
            (value) => value.toMap(),
          ),
      'severity':
          ?pulumi.Input.mapOptionalInputValue<Condition, Map<String, dynamic>>(
            severity,
            (value) => value.toMap(),
          ),
      'targetResourceType':
          ?pulumi.Input.mapOptionalInputValue<Condition, Map<String, dynamic>>(
            targetResourceType,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertContext: pulumi.decodeOptionalObjectInput(
        map['alertContext'],
        Condition.fromMap,
      ),
      alertRuleId: pulumi.decodeOptionalObjectInput(
        map['alertRuleId'],
        Condition.fromMap,
      ),
      alertRuleName: pulumi.decodeOptionalObjectInput(
        map['alertRuleName'],
        Condition.fromMap,
      ),
      description: pulumi.decodeOptionalObjectInput(
        map['description'],
        Condition.fromMap,
      ),
      monitorCondition: pulumi.decodeOptionalObjectInput(
        map['monitorCondition'],
        Condition.fromMap,
      ),
      monitorService: pulumi.decodeOptionalObjectInput(
        map['monitorService'],
        Condition.fromMap,
      ),
      severity: pulumi.decodeOptionalObjectInput(
        map['severity'],
        Condition.fromMap,
      ),
      targetResourceType: pulumi.decodeOptionalObjectInput(
        map['targetResourceType'],
        Condition.fromMap,
      ),
    );
  }
}
