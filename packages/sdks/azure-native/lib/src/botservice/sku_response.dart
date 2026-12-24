// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The SKU of the cognitive services account.
class const SkuResponse({
  /// The sku name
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
