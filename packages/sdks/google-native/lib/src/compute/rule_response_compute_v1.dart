// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'condition_response_compute_v1.dart';
import 'log_config_response_compute_v1.dart';

/// This is deprecated and has no effect. Do not use.
class const RuleResponseComputeV1({
  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<String> action,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<List<ConditionResponseComputeV1>> conditions,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<String> description,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<List<String>> ins,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<List<LogConfigResponseComputeV1>> logConfigs,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<List<String>> notIns,

  /// This is deprecated and has no effect. Do not use.
  required final pulumi.Input<List<String>> permissions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'conditions':
          pulumi.Input.mapInputValue<
            List<ConditionResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  ConditionResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': description,
      'ins': ins,
      'logConfigs':
          pulumi.Input.mapInputValue<
            List<LogConfigResponseComputeV1>,
            List<Map<String, dynamic>>
          >(
            logConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  LogConfigResponseComputeV1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'notIns': notIns,
      'permissions': permissions,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) =>
            pulumi.decodeObjectList(value, ConditionResponseComputeV1.fromMap),
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      ins: pulumi.decodeInput(
        map['ins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logConfigs: pulumi.decodeInput(
        map['logConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, LogConfigResponseComputeV1.fromMap),
      ),
      notIns: pulumi.decodeInput(
        map['notIns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
