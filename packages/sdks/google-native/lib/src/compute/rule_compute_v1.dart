// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_compute_v1.dart';
import 'log_config_compute_v1.dart';
import 'rule_action_compute_v1.dart';

/// This is deprecated and has no effect. Do not use.
class const RuleComputeV1({
  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<RuleActionComputeV1?>? action,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<ConditionComputeV1>?>? conditions,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<String?>? description,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? ins,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<LogConfigComputeV1>?>? logConfigs,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? notIns,

  /// This is deprecated and has no effect. Do not use.
  final pulumi.Input<List<String>?>? permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          ?pulumi.Input.mapOptionalInputValue<RuleActionComputeV1, String>(
            action,
            (value) => value.wireValue,
          ),
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConditionComputeV1>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'ins': ?ins,
      'logConfigs':
          ?pulumi.Input.mapOptionalInputValue<
            List<LogConfigComputeV1>,
            List<Map<String, dynamic>>
          >(
            logConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  LogConfigComputeV1,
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
        RuleActionComputeV1.fromValue,
      ),
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(value, ConditionComputeV1.fromMap),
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
        (value) => pulumi.decodeObjectList(value, LogConfigComputeV1.fromMap),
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
