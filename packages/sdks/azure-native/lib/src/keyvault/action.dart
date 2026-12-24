// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_rotation_policy_action_type.dart';

class const Action({
  /// The type of action.
  final pulumi.Input<KeyRotationPolicyActionType?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            KeyRotationPolicyActionType,
            String
          >(type, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeEnumOptionalInput(
        map['type'],
        KeyRotationPolicyActionType.fromValue,
      ),
    );
  }
}
