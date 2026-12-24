// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_capability.dart';
import 'sku_cost.dart';
import 'sku_location_info.dart';
import 'sku_setting_capacity.dart';

class const SkuSetting({
  /// The capabilities.
  final pulumi.Input<List<SkuCapability>?>? capabilities,

  /// The capacity.
  final pulumi.Input<SkuSettingCapacity?>? capacity,

  /// The costs.
  final pulumi.Input<List<SkuCost>?>? costs,

  /// The family.
  final pulumi.Input<String?>? family,

  /// The kind.
  final pulumi.Input<String?>? kind,

  /// The location info.
  final pulumi.Input<List<SkuLocationInfo>?>? locationInfo,

  /// The locations.
  final pulumi.Input<List<String>?>? locations,

  /// The name.
  required final pulumi.Input<String> name,

  /// The required features.
  final pulumi.Input<List<String>?>? requiredFeatures,

  /// The required quota ids.
  final pulumi.Input<List<String>?>? requiredQuotaIds,

  /// The size.
  final pulumi.Input<String?>? size,

  /// The tier.
  final pulumi.Input<String?>? tier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'capabilities':
          ?pulumi.Input.mapOptionalInputValue<
            List<SkuCapability>,
            List<Map<String, dynamic>>
          >(
            capabilities,
            (value) =>
                pulumi.Input.encodeList<SkuCapability, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'capacity':
          ?pulumi.Input.mapOptionalInputValue<
            SkuSettingCapacity,
            Map<String, dynamic>
          >(capacity, (value) => value.toMap()),
      'costs':
          ?pulumi.Input.mapOptionalInputValue<
            List<SkuCost>,
            List<Map<String, dynamic>>
          >(
            costs,
            (value) => pulumi.Input.encodeList<SkuCost, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'family': ?family,
      'kind': ?kind,
      'locationInfo':
          ?pulumi.Input.mapOptionalInputValue<
            List<SkuLocationInfo>,
            List<Map<String, dynamic>>
          >(
            locationInfo,
            (value) =>
                pulumi.Input.encodeList<SkuLocationInfo, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'locations': ?locations,
      'name': name,
      'requiredFeatures': ?requiredFeatures,
      'requiredQuotaIds': ?requiredQuotaIds,
      'size': ?size,
      'tier': ?tier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      capabilities: pulumi.decodeOptionalInput(
        map['capabilities'],
        (value) => pulumi.decodeObjectList(value, SkuCapability.fromMap),
      ),
      capacity: pulumi.decodeOptionalObjectInput(
        map['capacity'],
        SkuSettingCapacity.fromMap,
      ),
      costs: pulumi.decodeOptionalInput(
        map['costs'],
        (value) => pulumi.decodeObjectList(value, SkuCost.fromMap),
      ),
      family: pulumi.decodeOptionalInput(map['family'], pulumi.decodeString),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      locationInfo: pulumi.decodeOptionalInput(
        map['locationInfo'],
        (value) => pulumi.decodeObjectList(value, SkuLocationInfo.fromMap),
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      requiredFeatures: pulumi.decodeOptionalInput(
        map['requiredFeatures'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      requiredQuotaIds: pulumi.decodeOptionalInput(
        map['requiredQuotaIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      size: pulumi.decodeOptionalInput(map['size'], pulumi.decodeString),
      tier: pulumi.decodeOptionalInput(map['tier'], pulumi.decodeString),
    );
  }
}
