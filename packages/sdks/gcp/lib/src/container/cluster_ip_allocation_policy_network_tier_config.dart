// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterIpAllocationPolicyNetworkTierConfig({
  /// Network tier configuration.
  /// Accepted values are:
  /// * `NETWORK_TIER_DEFAULT`: (Default) Use project-level configuration.
  /// * `NETWORK_TIER_PREMIUM`: Premium network tier.
  /// * `NETWORK_TIER_STANDARD`: Standard network tier.
  required final pulumi.Input<String> networkTier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'networkTier': networkTier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkTier: pulumi.decodeInput(map['networkTier'], pulumi.decodeString),
    );
  }
}
