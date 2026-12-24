// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_compute_beta.dart';
import 'log_config_compute_beta.dart';
import 'rule_action_compute_beta.dart';

/// This is deprecated and has no effect. Do not use.
class const RuleComputeBeta({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<RuleActionComputeBeta?>? action,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<ConditionComputeBeta>?>? conditions,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<String?>? description,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? ins,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<LogConfigComputeBeta>?>? logConfigs,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? notIns,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<RuleActionComputeBeta, String>(
            action,
            (value) => value.wireValue,
          ),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConditionComputeBeta>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'ins': ?ins,
      'logConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<LogConfigComputeBeta>,
            List<Map<String, dynamic>>
          >(
            logConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  LogConfigComputeBeta,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notIns': ?notIns,
      'permissions': ?permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeEnumOptionalInput(
        map['action'],
        RuleActionComputeBeta.fromValue,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, ConditionComputeBeta.fromMap),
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
        (value) => pulumi.decodeObjectList(value, LogConfigComputeBeta.fromMap),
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
