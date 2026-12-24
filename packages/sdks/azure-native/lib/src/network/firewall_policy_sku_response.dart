// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU of Firewall policy.
class const FirewallPolicySkuResponse({
  /// Tier of Firewall Policy.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
