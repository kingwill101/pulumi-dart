// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'postgres_instance_sku_tier.dart';

/// The resource model definition representing SKU for Azure Database for PostgresSQL - Azure Arc
class PostgresInstanceSku {
  /// If the SKU supports scale out/in then the capacity integer should be included. If scale out/in is not possible for the resource this may be omitted.
  final pulumi.Input<int?>? capacity;

  /// Whether dev/test is enabled. When the dev field is set to true, the resource is used for dev/test purpose.
  final pulumi.Input<bool?>? dev;

  /// If the service has different generations of hardware, for the same SKU, then that can be captured here.
  final pulumi.Input<String?>? family;

  /// The name of the SKU.  It is typically a letter+number code
  final pulumi.Input<String> name;

  /// The SKU size. When the name field is the combination of tier and some other value, this would be the standalone code.
  final pulumi.Input<String?>? size;

  /// This field is required to be implemented by the Resource Provider if the service has more than one tier.
  final pulumi.Input<PostgresInstanceSkuTier?>? tier;

  /// Creates a new [PostgresInstanceSku].
  /// [capacity] If the SKU supports scale out/in then the capacity integer should be included. If scale out/in is not possible for the resource this may be omitted.
  /// [dev] Whether dev/test is enabled. When the dev field is set to true, the resource is used for dev/test purpose.
  /// [family] If the service has different generations of hardware, for the same SKU, then that can be captured here.
  /// [name] The name of the SKU.  It is typically a letter+number code
  /// [size] The SKU size. When the name field is the combination of tier and some other value, this would be the standalone code.
  /// [tier] This field is required to be implemented by the Resource Provider if the service has more than one tier.
  new({
    this.capacity,
    pulumi.Input<bool?>? dev,
    this.family,
    required this.name,
    this.size,
    pulumi.Input<PostgresInstanceSkuTier?>? tier,
  }) : dev = dev ?? pulumi.Input.fromValue(true),
       tier =
           tier ??
           pulumi.Input.fromValue(
             PostgresInstanceSkuTier.fromValue('Hyperscale'),
           );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capacity': ?capacity,
      'dev': ?dev,
      'family': ?family,
      'name': name,
      'size': ?size,
      'tier':
          ?pulumi.Input.mapOptionalInputValue<PostgresInstanceSkuTier, String>(
            tier,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      dev: pulumi.decodeOptionalInput(map['dev'], pulumi.decodeBool),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      tier: pulumi.decodeEnumOptionalInput(
        map['tier'],
        PostgresInstanceSkuTier.fromValue,
      ),
    );
  }
}
