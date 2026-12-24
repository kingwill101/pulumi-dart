// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'location_profile_response.dart';

/// Represents the configuration for additional locations where Fleet resources may be deployed.
class const AdditionalLocationsProfileResponse({
  /// The list of location profiles.
  required final pulumi.Input<List<LocationProfileResponse>> locationProfiles,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'locationProfiles':
          pulumi.Input.mapInputValue<
            List<LocationProfileResponse>,
            List<Map<String, dynamic>>
          >(
            locationProfiles,
            (value) =>
                pulumi.Input.encodeList<
                  LocationProfileResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      locationProfiles: pulumi.decodeInput(
        map['locationProfiles'],
        (value) =>
            pulumi.decodeObjectList(value, LocationProfileResponse.fromMap),
      ),
    );
  }
}
