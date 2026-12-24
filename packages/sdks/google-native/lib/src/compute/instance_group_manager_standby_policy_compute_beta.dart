// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_group_manager_standby_policy_mode_compute_beta.dart';

class const InstanceGroupManagerStandbyPolicyComputeBeta({
  final pulumi.Input<int?>? initialDelaySec,

  /// Defines behaviour of using instances from standby pool to resize MIG.
  final pulumi.Input<InstanceGroupManagerStandbyPolicyModeComputeBeta?>? mode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'initialDelaySec': ?initialDelaySec,
      'mode':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceGroupManagerStandbyPolicyModeComputeBeta,
            String
          >(mode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      initialDelaySec: pulumi.decodeOptionalInput(
        map['initialDelaySec'],
        pulumi.decodeInt,
      ),
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        InstanceGroupManagerStandbyPolicyModeComputeBeta.fromValue,
      ),
    );
  }
}
