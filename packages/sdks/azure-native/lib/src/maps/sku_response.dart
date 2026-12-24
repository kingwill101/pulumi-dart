// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU of the Maps Account.
class const SkuResponse({
  /// The name of the SKU, in standard format (such as G2).
  required final pulumi.Input<String> name,

  /// Gets the sku tier. This is based on the SKU name.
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
