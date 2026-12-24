// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_availability_zone_filter.dart';

/// Result data returned by getAvailabilityZone.
class const GetAvailabilityZoneResult({
  final bool? allAvailabilityZones,
  final List<GetAvailabilityZoneFilter>? filters,

  /// Long name of the Availability Zone group, Local Zone group, or Wavelength Zone group.
  final String? groupLongName,

  /// Name of the zone group. For example: `us-east-1-zg-1`, `us-west-2-lax-1`, or `us-east-1-wl1-bos-wlz-1`.
  final String? groupName,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// Part of the AZ name that appears after the region name, uniquely identifying the AZ within its region. For Availability Zones this is usually a single letter, for example `a` for the `us-west-2a` zone. For Local and Wavelength Zones this is a longer string, for example `wl1-sfo-wlz-1` for the `us-west-2-wl1-sfo-wlz-1` zone.
  final String? nameSuffix,

  /// Name of the location from which the address is advertised.
  final String? networkBorderGroup,

  /// For Availability Zones, this always has the value of `opt-in-not-required`. For Local Zones, this is the opt in status. The possible values are `opted-in` and `not-opted-in`.
  final String? optInStatus,

  /// ID of the zone that handles some of the Local Zone or Wavelength Zone control plane operations, such as API calls.
  final String? parentZoneId,

  /// Name of the zone that handles some of the Local Zone or Wavelength Zone control plane operations, such as API calls.
  final String? parentZoneName,
  final String? region,
  final String? state,
  final String? zoneId,

  /// Type of zone. Values are `availability-zone`, `local-zone`, and `wavelength-zone`.
  final String? zoneType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allAvailabilityZones': ?allAvailabilityZones,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAvailabilityZoneFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'groupLongName': ?groupLongName,
      'groupName': ?groupName,
      'id': ?id,
      'name': ?name,
      'nameSuffix': ?nameSuffix,
      'networkBorderGroup': ?networkBorderGroup,
      'optInStatus': ?optInStatus,
      'parentZoneId': ?parentZoneId,
      'parentZoneName': ?parentZoneName,
      'region': ?region,
      'state': ?state,
      'zoneId': ?zoneId,
      'zoneType': ?zoneType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allAvailabilityZones: pulumi.decodeOptional(
        map['allAvailabilityZones'],
        pulumi.decodeBool,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetAvailabilityZoneFilter.fromMap),
      ),
      groupLongName: pulumi.decodeOptional(
        map['groupLongName'],
        pulumi.decodeString,
      ),
      groupName: pulumi.decodeOptional(map['groupName'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      nameSuffix: pulumi.decodeOptional(map['nameSuffix'], pulumi.decodeString),
      networkBorderGroup: pulumi.decodeOptional(
        map['networkBorderGroup'],
        pulumi.decodeString,
      ),
      optInStatus: pulumi.decodeOptional(
        map['optInStatus'],
        pulumi.decodeString,
      ),
      parentZoneId: pulumi.decodeOptional(
        map['parentZoneId'],
        pulumi.decodeString,
      ),
      parentZoneName: pulumi.decodeOptional(
        map['parentZoneName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      zoneId: pulumi.decodeOptional(map['zoneId'], pulumi.decodeString),
      zoneType: pulumi.decodeOptional(map['zoneType'], pulumi.decodeString),
    );
  }
}
