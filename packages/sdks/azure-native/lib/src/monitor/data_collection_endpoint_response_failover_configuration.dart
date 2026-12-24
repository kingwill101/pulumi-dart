// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_spec_response.dart';

/// Failover configuration on this endpoint. This property is READ-ONLY.
class const DataCollectionEndpointResponseFailoverConfiguration({
  /// Active location where data flow will occur.
  final pulumi.Input<String?>? activeLocation,

  /// Locations that are configured for failover.
  final pulumi.Input<List<LocationSpecResponse>?>? locations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeLocation': ?activeLocation,
      'locations':
          ?pulumi.Input.mapOptionalInputValue<
            List<LocationSpecResponse>,
            List<Map<String, dynamic>>
          >(
            locations,
            (value) =>
                pulumi.Input.encodeList<
                  LocationSpecResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeLocation: pulumi.decodeOptionalInput(
        map['activeLocation'],
        pulumi.decodeString,
      ),
      locations: pulumi.decodeOptionalInput(
        map['locations'],
        (value) => pulumi.decodeObjectList(value, LocationSpecResponse.fromMap),
      ),
    );
  }
}
