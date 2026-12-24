// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// SQL pool SKU
class const SkuResponse({
  /// If the SKU supports scale out/in then the capacity integer should be included. If scale out/in is not possible for the resource this may be omitted.
  final pulumi.Input<int?>? capacity,

  /// The SKU name
  final pulumi.Input<String?>? name,

  /// The service tier
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'name': ?name,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
