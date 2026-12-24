// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_zones_zone.dart';

/// Result data returned by getZones.
class const GetZonesResult({
  /// The ID of this resource.
  final String? id,

  /// Filter results using a [Label Selector](https://docs.hetzner.cloud/reference/cloud#label-selector)
  final String? withSelector,
  final List<GetZonesZone>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'withSelector': ?withSelector,
      'zones': ?switch (zones) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetZonesZone, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      withSelector: pulumi.decodeOptional(
        map['withSelector'],
        pulumi.decodeString,
      ),
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeObjectList(value, GetZonesZone.fromMap),
      ),
    );
  }
}
