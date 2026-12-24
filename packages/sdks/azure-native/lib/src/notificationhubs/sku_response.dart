// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The Sku description for a namespace
class const SkuResponse({
  /// Gets or sets the capacity of the resource
  final pulumi.Input<int?>? capacity,

  /// Gets or sets the Sku Family
  final pulumi.Input<String?>? family,

  /// Namespace SKU name.
  required final pulumi.Input<String> name,

  /// Gets or sets the Sku size
  final pulumi.Input<String?>? size,

  /// Gets or sets the tier of particular sku
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'family': ?family,
      'name': name,
      'size': ?size,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
