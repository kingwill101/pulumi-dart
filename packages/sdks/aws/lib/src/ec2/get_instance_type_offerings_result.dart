// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_type_offerings_filter.dart';

/// Result data returned by getInstanceTypeOfferings.
class const GetInstanceTypeOfferingsResult({
  final List<GetInstanceTypeOfferingsFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// List of EC2 Instance Types.
  final List<String>? instanceTypes,
  final String? locationType,

  /// List of location types.
  final List<String>? locationTypes,

  /// List of locations.
  final List<String>? locations,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetInstanceTypeOfferingsFilter,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'id': ?id,
      'instanceTypes': ?instanceTypes,
      'locationType': ?locationType,
      'locationTypes': ?locationTypes,
      'locations': ?locations,
      'region': ?region,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceTypeOfferingsFilter.fromMap,
        ),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceTypes: pulumi.decodeOptional(
        map['instanceTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      locationType: pulumi.decodeOptional(
        map['locationType'],
        pulumi.decodeString,
      ),
      locationTypes: pulumi.decodeOptional(
        map['locationTypes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      locations: pulumi.decodeOptional(
        map['locations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
