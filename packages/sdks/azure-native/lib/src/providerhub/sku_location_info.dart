// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_zone_detail.dart';

class const SkuLocationInfo({
  /// The extended locations.
  final pulumi.Input<List<String>?>? extendedLocations,

  /// The location.
  required final pulumi.Input<String> location,

  /// The type.
  final pulumi.Input<dynamic>? type,

  /// The zone details.
  final pulumi.Input<List<SkuZoneDetail>?>? zoneDetails,

  /// The zones.
  final pulumi.Input<List<String>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'extendedLocations': ?extendedLocations,
      'location': location,
      'type': ?type,
      'zoneDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<SkuZoneDetail>,
            List<Map<String, dynamic>>
          >(
            zoneDetails,
            (value) =>
                pulumi.Input.encodeList<SkuZoneDetail, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'zones': ?zones,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      extendedLocations: pulumi.decodeOptionalInput(
        map['extendedLocations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], (value) => value),
      zoneDetails: pulumi.decodeOptionalInput(
        map['zoneDetails'],
        (value) => pulumi.decodeObjectList(value, SkuZoneDetail.fromMap),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
