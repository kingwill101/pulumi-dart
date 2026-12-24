// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetClusterIpAllocationPolicyNetworkTierConfig({
  /// Network tier configuration.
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
