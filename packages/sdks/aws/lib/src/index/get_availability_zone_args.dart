// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_availability_zone_filter.dart';

/// {@template pulumi_index_get_availability_zone_get_availability_zone_args_doc}
/// Arguments for getAvailabilityZone.
/// {@endtemplate}
/// {@macro pulumi_index_get_availability_zone_get_availability_zone_args_doc}
class const GetAvailabilityZoneArgs({
  /// Set to `true` to include all Availability Zones and Local Zones regardless of your opt in status.
  final pulumi.Input<bool?>? allAvailabilityZones,

  /// Configuration block(s) for filtering. Detailed below.
  final pulumi.Input<List<GetAvailabilityZoneFilter>?>? filters,

  /// Full name of the availability zone to select.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Specific availability zone state to require. May be any of `"available"`, `"information"` or `"impaired"`.
  final pulumi.Input<String?>? state,

  /// Zone ID of the availability zone to select.
  final pulumi.Input<String?>? zoneId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allAvailabilityZones': ?allAvailabilityZones,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetAvailabilityZoneFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  GetAvailabilityZoneFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'name': ?name,
      'region': ?region,
      'state': ?state,
      'zoneId': ?zoneId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allAvailabilityZones: pulumi.decodeOptionalInput(
        map['allAvailabilityZones'],
        pulumi.decodeBool,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) =>
            pulumi.decodeObjectList(value, GetAvailabilityZoneFilter.fromMap),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      zoneId: pulumi.decodeOptionalInput(map['zoneId'], pulumi.decodeString),
    );
  }
}
