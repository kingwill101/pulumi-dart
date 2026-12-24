// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'bare_metal_cluster_upgrade_policy_policy.dart';

/// BareMetalClusterUpgradePolicy defines the cluster upgrade policy.
class const BareMetalClusterUpgradePolicy({
  /// Specifies which upgrade policy to use.
  final pulumi.Input<BareMetalClusterUpgradePolicyPolicy?>? policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            BareMetalClusterUpgradePolicyPolicy,
            String
          >(policy, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policy: pulumi.decodeEnumOptionalInput(
        map['policy'],
        BareMetalClusterUpgradePolicyPolicy.fromValue,
      ),
    );
  }
}
