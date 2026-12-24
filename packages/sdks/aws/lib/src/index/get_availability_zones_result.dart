// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_availability_zones_filter.dart';

/// Result data returned by getAvailabilityZones.
class const GetAvailabilityZonesResult({
  final bool? allAvailabilityZones,
  final List<String>? excludeNames,
  final List<String>? excludeZoneIds,
  final List<GetAvailabilityZonesFilter>? filters,

  /// Set of the Availability Zone Group names. For Availability Zones, this is the same value as the Region name. For Local Zones, the name of the associated group, for example `us-west-2-lax-1`.
  final List<String>? groupNames,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of the Availability Zone names available to the account.
  final List<String>? names,
  final String? region,
  final String? state,

  /// List of the Availability Zone IDs available to the account.
  final List<String>? zoneIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allAvailabilityZones': ?allAvailabilityZones,
      'excludeNames': ?excludeNames,
      'excludeZoneIds': ?excludeZoneIds,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAvailabilityZonesFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'groupNames': ?groupNames,
      'id': ?id,
      'names': ?names,
      'region': ?region,
      'state': ?state,
      'zoneIds': ?zoneIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allAvailabilityZones: pulumi.decodeOptional(
        map['allAvailabilityZones'],
        pulumi.decodeBool,
      ),
      excludeNames: pulumi.decodeOptional(
        map['excludeNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludeZoneIds: pulumi.decodeOptional(
        map['excludeZoneIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetAvailabilityZonesFilter.fromMap),
      ),
      groupNames: pulumi.decodeOptional(
        map['groupNames'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      zoneIds: pulumi.decodeOptional(
        map['zoneIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
