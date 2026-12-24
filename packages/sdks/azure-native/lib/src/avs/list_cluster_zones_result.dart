// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_zone_response.dart';

/// Result data returned by listClusterZones.
class const ListClusterZonesResult({
  /// Zone and associated hosts info
  final List<ClusterZoneResponse>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'zones': ?switch (zones) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<ClusterZoneResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      zones: pulumi.decodeOptional(
        map['zones'],
        (value) => pulumi.decodeObjectList(value, ClusterZoneResponse.fromMap),
      ),
    );
  }
}
