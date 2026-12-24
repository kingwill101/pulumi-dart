// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// BareMetalClusterUpgradePolicy defines the cluster upgrade policy.
class const BareMetalClusterUpgradePolicyResponse({
  /// Specifies which upgrade policy to use.
  required final pulumi.Input<String> policy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policy': policy};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(policy: pulumi.decodeInput(map['policy'], pulumi.decodeString));
  }
}
