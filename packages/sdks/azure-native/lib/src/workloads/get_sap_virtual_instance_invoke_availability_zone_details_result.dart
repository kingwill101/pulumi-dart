// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sapavailability_zone_pair_response.dart';

/// Result data returned by getSapVirtualInstanceInvokeAvailabilityZoneDetails.
class const GetSapVirtualInstanceInvokeAvailabilityZoneDetailsResult({
  /// Gets the list of availability zone pairs.
  final List<SAPAvailabilityZonePairResponse>? availabilityZonePairs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilityZonePairs': ?switch (availabilityZonePairs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            SAPAvailabilityZonePairResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilityZonePairs: pulumi.decodeOptional(
        map['availabilityZonePairs'],
        (value) => pulumi.decodeObjectList(
          value,
          SAPAvailabilityZonePairResponse.fromMap,
        ),
      ),
    );
  }
}
