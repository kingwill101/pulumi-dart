// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The sku determines the type of environment, either Gen1 (S1 or S2) or Gen2 (L1). For Gen1 environments the sku determines the capacity of the environment, the ingress rate, and the billing rate.
class const SkuResponse({
  /// The capacity of the sku. For Gen1 environments, this value can be changed to support scale out of environments after they have been created.
  required final pulumi.Input<int> capacity,

  /// The name of this SKU.
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'capacity': capacity, 'name': name};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
