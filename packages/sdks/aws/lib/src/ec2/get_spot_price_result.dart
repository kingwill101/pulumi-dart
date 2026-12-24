// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_spot_price_filter.dart';

/// Result data returned by getSpotPrice.
class const GetSpotPriceResult({
  final String? availabilityZone,
  final List<GetSpotPriceFilter>? filters,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? instanceType,
  final String? region,

  /// Most recent Spot Price value for the given instance type and AZ.
  final String? spotPrice,

  /// The timestamp at which the Spot Price value was published.
  final String? spotPriceTimestamp,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZone': ?availabilityZone,
      'filters': ?switch (filters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetSpotPriceFilter, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'id': ?id,
      'instanceType': ?instanceType,
      'region': ?region,
      'spotPrice': ?spotPrice,
      'spotPriceTimestamp': ?spotPriceTimestamp,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZone: pulumi.decodeOptional(
        map['availabilityZone'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptional(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, GetSpotPriceFilter.fromMap),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceType: pulumi.decodeOptional(
        map['instanceType'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      spotPrice: pulumi.decodeOptional(map['spotPrice'], pulumi.decodeString),
      spotPriceTimestamp: pulumi.decodeOptional(
        map['spotPriceTimestamp'],
        pulumi.decodeString,
      ),
    );
  }
}
