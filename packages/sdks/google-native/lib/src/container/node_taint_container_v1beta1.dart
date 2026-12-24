// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'node_taint_effect_container_v1beta1.dart';

/// Kubernetes taint is composed of three fields: key, value, and effect. Effect can only be one of three types: NoSchedule, PreferNoSchedule or NoExecute. See [here](https://kubernetes.io/docs/concepts/configuration/taint-and-toleration) for more information, including usage and the valid values.
class const NodeTaintContainerV1beta1({
  /// Effect for taint.
  final pulumi.Input<NodeTaintEffectContainerV1beta1?>? effect,

  /// Key for taint.
  final pulumi.Input<String?>? key,

  /// Value for taint.
  final pulumi.Input<String?>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'effect':
          ?pulumi.Input.mapOptionalInputValue<
            NodeTaintEffectContainerV1beta1,
            String
          >(effect, (value) => value.wireValue),
      'key': ?key,
      'value': ?value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      effect: pulumi.decodeEnumOptionalInput(
        map['effect'],
        NodeTaintEffectContainerV1beta1.fromValue,
      ),
      key: pulumi.decodeOptionalInput(map['key'], pulumi.decodeString),
      value: pulumi.decodeOptionalInput(map['value'], pulumi.decodeString),
    );
  }
}
