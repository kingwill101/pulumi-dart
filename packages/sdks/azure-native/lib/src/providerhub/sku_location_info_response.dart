// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sku_zone_detail_response.dart';

class const SkuLocationInfoResponse({
  /// The extended locations.
  final pulumi.Input<List<String>?>? extendedLocations,

  /// The location.
  required final pulumi.Input<String> location,

  /// The type.
  final pulumi.Input<String?>? type,

  /// The zone details.
  final pulumi.Input<List<SkuZoneDetailResponse>?>? zoneDetails,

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
            List<SkuZoneDetailResponse>,
            List<Map<String, dynamic>>
          >(
            zoneDetails,
            (value) =>
                pulumi.Input.encodeList<
                  SkuZoneDetailResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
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
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      zoneDetails: pulumi.decodeOptionalInput(
        map['zoneDetails'],
        (value) =>
            pulumi.decodeObjectList(value, SkuZoneDetailResponse.fromMap),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
