// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// An ARM Resource SKU.
class const SkuResponse({
  /// Capacity of the particular SKU.
  final pulumi.Input<int?>? capacity,

  /// If the service has different generations of hardware, for the same SKU, then that can be captured here.
  final pulumi.Input<String?>? family,

  /// The name of the SKU, typically, a letter + Number code, e.g. P3.
  required final pulumi.Input<String> name,

  /// Size of the particular SKU
  final pulumi.Input<String?>? size,

  /// The tier or edition of the particular SKU, e.g. Basic, Premium.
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
