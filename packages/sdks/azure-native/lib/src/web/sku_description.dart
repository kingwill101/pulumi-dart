// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'capability.dart';
import 'sku_capacity.dart';

/// Description of a SKU for a scalable resource.
class const SkuDescription({
  /// Capabilities of the SKU, e.g., is traffic manager enabled?
  final pulumi.Input<List<Capability>?>? capabilities,

  /// Current number of instances assigned to the resource.
  final pulumi.Input<int?>? capacity,

  /// Family code of the resource SKU.
  final pulumi.Input<String?>? family,

  /// Locations of the SKU.
  final pulumi.Input<List<String>?>? locations,

  /// Name of the resource SKU.
  final pulumi.Input<String?>? name,

  /// Size specifier of the resource SKU.
  final pulumi.Input<String?>? size,

  /// Min, max, and default scale values of the SKU.
  final pulumi.Input<SkuCapacity?>? skuCapacity,

  /// Service tier of the resource SKU.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            List<Capability>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<Capability, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'capacity': ?capacity,
      'family': ?family,
      'locations': ?locations,
      'name': ?name,
      'size': ?size,
      'skuCapacity':
          ?pulumi.Input.mapOptionalInputValue<
            SkuCapacity,
            Map<String, dynamic>
          >(skuCapacity, (value) => value.toMap()),
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeObjectList(value, Capability.fromMap),
      ),
      capacity: pulumi.decodeOptionalInput(map['capacity'], pulumi.decodeInt),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      skuCapacity: pulumi.decodeOptionalObjectInput(
        map['skuCapacity'],
        SkuCapacity.fromMap,
      ),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
