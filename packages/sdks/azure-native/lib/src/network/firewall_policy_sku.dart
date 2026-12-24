import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU of Firewall policy.
class const FirewallPolicySku({
  /// Tier of Firewall Policy.
  final pulumi.Input<dynamic>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tier: pulumi.decodeOptionalInput(map['tier'], (value) => value),
    );
  }
}
