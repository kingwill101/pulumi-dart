// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'update_policy_mode_alloydb_v1beta.dart';

/// Policy to be used while updating the instance.
class const UpdatePolicyAlloydbV1beta({
  /// Mode for updating the instance.
  final pulumi.Input<UpdatePolicyModeAlloydbV1beta?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            UpdatePolicyModeAlloydbV1beta,
            String
          >(mode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        UpdatePolicyModeAlloydbV1beta.fromValue,
      ),
    );
  }
}
