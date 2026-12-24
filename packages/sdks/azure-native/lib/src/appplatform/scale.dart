// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'scale_rule.dart';

/// Azure Spring Apps scaling configurations.
class Scale {
  /// Optional. Maximum number of container replicas. Defaults to 10 if not set.
  final pulumi.Input<int?>? maxReplicas;

  /// Optional. Minimum number of container replicas.
  final pulumi.Input<int?>? minReplicas;

  /// Scaling rules.
  final pulumi.Input<List<ScaleRule>?>? rules;

  /// Creates a new [Scale].
  /// [maxReplicas] Optional. Maximum number of container replicas. Defaults to 10 if not set.
  /// [minReplicas] Optional. Minimum number of container replicas.
  /// [rules] Scaling rules.
  new({pulumi.Input<int?>? maxReplicas, this.minReplicas, this.rules})
    : maxReplicas = maxReplicas ?? pulumi.Input.fromValue(10);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'maxReplicas': ?maxReplicas,
      'minReplicas': ?minReplicas,
      'rules':
          ?pulumi.Input.mapOptionalInputValue<
            List<ScaleRule>,
            List<Map<String, dynamic>>
          >(
            rules,
            (value) => pulumi.Input.encodeList<ScaleRule, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      maxReplicas: pulumi.decodeOptionalInput(
        map['maxReplicas'],
        pulumi.decodeInt,
      ),
      minReplicas: pulumi.decodeOptionalInput(
        map['minReplicas'],
        pulumi.decodeInt,
      ),
      rules: pulumi.decodeOptionalInput(
        map['rules'],
        (value) => pulumi.decodeObjectList(value, ScaleRule.fromMap),
      ),
    );
  }
}
