// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'lat_lng_response.dart';
import 'postal_address_response.dart';

/// Output only. A resource that represents a location with full geographic information.
class const LocationResponse({
  /// An object representing a latitude/longitude pair.
  required final pulumi.Input<LatLngResponse> latLng,

  /// The type of a location, which corresponds to the address lines field of PostalAddress. For example, "Downtown, Atlanta, GA, USA" has a type of LocationType#NEIGHBORHOOD, and "Kansas City, KS, USA" has a type of LocationType#LOCALITY.
  required final pulumi.Input<String> locationType,

  /// Postal address of the location that includes human readable information, such as postal delivery and payments addresses. Given a postal address, a postal service can deliver items to a premises, P.O. Box, or other delivery location.
  required final pulumi.Input<PostalAddressResponse> postalAddress,

  /// Radius in miles of the job location. This value is derived from the location bounding box in which a circle with the specified radius centered from LatLng covers the area associated with the job location. For example, currently, "Mountain View, CA, USA" has a radius of 6.17 miles.
  required final pulumi.Input<double> radiusInMiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'latLng':
          pulumi.Input.mapInputValue<LatLngResponse, Map<String, dynamic>>(
            latLng,
            (value) => value.toMap(),
          ),
      'locationType': locationType,
      'postalAddress':
          pulumi.Input.mapInputValue<
            PostalAddressResponse,
            Map<String, dynamic>
          >(postalAddress, (value) => value.toMap()),
      'radiusInMiles': radiusInMiles,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      latLng: pulumi.decodeObjectInput(map['latLng'], LatLngResponse.fromMap),
      locationType: pulumi.decodeInput(
        map['locationType'],
        pulumi.decodeString,
      ),
      postalAddress: pulumi.decodeObjectInput(
        map['postalAddress'],
        PostalAddressResponse.fromMap,
      ),
      radiusInMiles: pulumi.decodeInput(
        map['radiusInMiles'],
        pulumi.decodeNumber,
      ),
    );
  }
}
