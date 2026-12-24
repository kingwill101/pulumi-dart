// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition.dart';
import 'log_config.dart';
import 'rule_action.dart';

/// This is deprecated and has no effect. Do not use.
class const Rule({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<RuleAction?>? action,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<Condition>?>? conditions,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<String?>? description,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? ins,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<LogConfig>?>? logConfigs,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? notIns,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': ?pulumi.Input.mapOptionalInputValue<RuleAction, String>(
        action,
        (value) => value.wireValue,
      ),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<Condition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) => pulumi.Input.encodeList<Condition, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'description': ?description,
      'ins': ?ins,
      'logConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<LogConfig>,
            List<Map<String, dynamic>>
          >(
            logConfigs,
            (value) => pulumi.Input.encodeList<LogConfig, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'notIns': ?notIns,
      'permissions': ?permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeEnumOptionalInput(
        map['action'],
        RuleAction.fromValue,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, Condition.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      ins: pulumi.decodeOptionalInput(
        map['ins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logConfigs: pulumi.decodeOptionalInput(
        map['logConfigs'],
        (value) => pulumi.decodeObjectList(value, LogConfig.fromMap),
      ),
      notIns: pulumi.decodeOptionalInput(
        map['notIns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissions: pulumi.decodeOptionalInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
