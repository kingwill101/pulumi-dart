// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_rotation_policy_attributes.dart';
import 'lifetime_action.dart';

class const RotationPolicy({
  /// The attributes of key rotation policy.
  final pulumi.Input<KeyRotationPolicyAttributes?>? attributes,

  /// The lifetimeActions for key rotation action.
  final pulumi.Input<List<LifetimeAction>?>? lifetimeActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            KeyRotationPolicyAttributes,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'lifetimeActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LifetimeAction>,
            List<Map<String, dynamic>>
          >(
            lifetimeActions,
            (value) =>
                pulumi.Input.encodeList<LifetimeAction, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        KeyRotationPolicyAttributes.fromMap,
      ),
      lifetimeActions: pulumi.decodeOptionalInput(
        map['lifetimeActions'],
        (value) => pulumi.decodeObjectList(value, LifetimeAction.fromMap),
      ),
    );
  }
}
