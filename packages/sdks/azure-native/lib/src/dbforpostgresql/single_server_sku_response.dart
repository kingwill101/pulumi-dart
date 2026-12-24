// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Billing information related properties of a server.
class const SingleServerSkuResponse({
  /// The scale up/out capacity, representing server's compute units.
  final pulumi.Input<int?>? capacity,

  /// The family of hardware.
  final pulumi.Input<String?>? family,

  /// The name of the sku, typically, tier + family + cores, e.g. B_Gen4_1, GP_Gen5_8.
  required final pulumi.Input<String> name,

  /// The size code, to be interpreted by resource as appropriate.
  final pulumi.Input<String?>? size,

  /// The tier of the particular SKU, e.g. Basic.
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
