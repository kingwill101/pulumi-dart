// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU of an Azure Firewall.
class const AzureFirewallSkuResponse({
  /// Name of an Azure Firewall SKU.
  final pulumi.Input<String?>? name,

  /// Tier of an Azure Firewall.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'tier': ?tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
