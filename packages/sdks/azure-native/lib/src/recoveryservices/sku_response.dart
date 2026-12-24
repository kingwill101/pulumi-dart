// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Identifies the unique system identifier for each Azure resource.
class const SkuResponse({
  /// The sku capacity
  final pulumi.Input<String?>? capacity,

  /// The sku family
  final pulumi.Input<String?>? family,

  /// Name of SKU is RS0 (Recovery Services 0th version) and the tier is standard tier. They do not have affect on backend storage redundancy or any other vault settings. To manage storage redundancy, use the backupstorageconfig
  required final pulumi.Input<String> name,

  /// The sku size
  final pulumi.Input<String?>? size,

  /// The Sku tier.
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
      capacity: pulumi.decodeOptionalInput(
        map['capacity'],
        pulumi.decodeString,
      ),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
