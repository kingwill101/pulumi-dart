// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Sku, to be associated with a SiteNetworkService.
class const SkuResponse({
  /// Name of this Sku
  required final pulumi.Input<String> name,

  /// The SKU tier based on the SKU name.
  required final pulumi.Input<String> tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': name, 'tier': tier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeInput(map['tier'], pulumi.decodeString),
    );
  }
}
