// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_policy_mode.dart';

/// Policy to be used while updating the instance.
class const UpdatePolicy({
  /// Mode for updating the instance.
  final pulumi.Input<UpdatePolicyMode?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode': ?pulumi.Input.mapOptionalInputValue<UpdatePolicyMode, String>(
        mode,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        UpdatePolicyMode.fromValue,
      ),
    );
  }
}
