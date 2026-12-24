// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The resource model definition representing SKU for Azure Managed Instance - Azure Arc
class SqlManagedInstanceSkuResponse {
  /// The SKU capacity
  final pulumi.Input<int?>? capacity;

  /// Whether dev/test is enabled. When the dev field is set to true, the resource is used for dev/test purpose.
  final pulumi.Input<bool?>? dev;

  /// The SKU family
  final pulumi.Input<String?>? family;

  /// The name of the SKU.
  final pulumi.Input<String> name;

  /// The SKU size. When the name field is the combination of tier and some other value, this would be the standalone code.
  final pulumi.Input<String?>? size;

  /// The pricing tier for the instance.
  final pulumi.Input<String?>? tier;

  /// Creates a new [SqlManagedInstanceSkuResponse].
  /// [capacity] The SKU capacity
  /// [dev] Whether dev/test is enabled. When the dev field is set to true, the resource is used for dev/test purpose.
  /// [family] The SKU family
  /// [name] The name of the SKU.
  /// [size] The SKU size. When the name field is the combination of tier and some other value, this would be the standalone code.
  /// [tier] The pricing tier for the instance.
  new({
    this.capacity,
    pulumi.Input<bool?>? dev,
    this.family,
    required this.name,
    this.size,
    pulumi.Input<String?>? tier,
  }) : dev = dev ?? pulumi.Input.fromValue(true),
       tier = tier ?? pulumi.Input.fromValue('GeneralPurpose');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'dev': ?dev,
      'family': ?family,
      'name': name,
      'size': ?size,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeBool),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
