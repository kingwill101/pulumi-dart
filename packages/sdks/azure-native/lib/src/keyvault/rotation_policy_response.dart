// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_rotation_policy_attributes_response.dart';
import 'lifetime_action_response.dart';

class const RotationPolicyResponse({
  /// The attributes of key rotation policy.
  final pulumi.Input<KeyRotationPolicyAttributesResponse?>? attributes,

  /// The lifetimeActions for key rotation action.
  final pulumi.Input<List<LifetimeActionResponse>?>? lifetimeActions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attributes':
          ?pulumi.Input.mapOptionalInputValue<
            KeyRotationPolicyAttributesResponse,
            Map<String, dynamic>
          >(attributes, (value) => value.toMap()),
      'lifetimeActions':
          ?pulumi.Input.mapOptionalInputValue<
            List<LifetimeActionResponse>,
            List<Map<String, dynamic>>
          >(
            lifetimeActions,
            (value) =>
                pulumi.Input.encodeList<
                  LifetimeActionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attributes: pulumi.decodeOptionalObjectInput(
        map['attributes'],
        KeyRotationPolicyAttributesResponse.fromMap,
      ),
      lifetimeActions: pulumi.decodeOptionalInput(
        map['lifetimeActions'],
        (value) =>
            pulumi.decodeObjectList(value, LifetimeActionResponse.fromMap),
      ),
    );
  }
}
