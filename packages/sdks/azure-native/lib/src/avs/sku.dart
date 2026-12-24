// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_tier.dart';

/// The resource model definition representing SKU
class const Sku({
  /// If the SKU supports scale out/in then the capacity integer should be included. If scale out/in is not possible for the resource this may be omitted.
  final pulumi.Input<int?>? capacity,

  /// If the service has different generations of hardware, for the same SKU, then that can be captured here.
  final pulumi.Input<String?>? family,

  /// The name of the SKU. E.g. P3. It is typically a letter+number code
  required final pulumi.Input<String> name,

  /// The SKU size. When the name field is the combination of tier and some other value, this would be the standalone code.
  final pulumi.Input<String?>? size,

  /// This field is required to be implemented by the Resource Provider if the service has more than one tier, but is not required on a PUT.
  final pulumi.Input<SkuTier?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'family': ?family,
      'name': name,
      'size': ?size,
      'tier': ?pulumi.Input.mapOptionalInputValue<SkuTier, String>(
        tier,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      tier: pulumi.decodeEnumOptionalInput(map['tier'], SkuTier.fromValue),
    );
  }
}
