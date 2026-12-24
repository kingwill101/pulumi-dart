// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SKU for the resource.
class const SkuResponse({
  /// The SKU capacity.
  final pulumi.Input<int?>? capacity,

  /// The SKU family.
  final pulumi.Input<String?>? family,

  /// The SKU model.
  final pulumi.Input<String?>? model,

  /// The SKU name.
  final pulumi.Input<String?>? name,

  /// The SKU size.
  final pulumi.Input<String?>? size,

  /// The SKU tier.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'family': ?family,
      'model': ?model,
      'name': ?name,
      'size': ?size,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
