// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'a2_aextended_location_details_response.dart';
import 'a2_afabric_specific_location_details_response.dart';
import 'a2_azone_details_response.dart';

/// Azure Fabric Specific Details.
class const AzureFabricSpecificDetailsResponse({
  /// The container Ids for the Azure fabric.
  final pulumi.Input<List<String>?>? containerIds,

  /// The ExtendedLocations.
  final pulumi.Input<List<A2AExtendedLocationDetailsResponse>?>?
  extendedLocations,

  /// Gets the class type. Overridden in derived classes.
  /// Expected value is 'Azure'.
  required final pulumi.Input<String> instanceType,

  /// The Location for the Azure fabric.
  final pulumi.Input<String?>? location,

  /// The location details.
  final pulumi.Input<List<A2AFabricSpecificLocationDetailsResponse>?>?
  locationDetails,

  /// The zones.
  final pulumi.Input<List<A2AZoneDetailsResponse>?>? zones,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'containerIds': ?containerIds,
      'extendedLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<A2AExtendedLocationDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            extendedLocations,
            (value) =>
                pulumi.Input.encodeList<
                  A2AExtendedLocationDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'instanceType': instanceType,
      'location': ?location,
      'locationDetails':
          ?pulumi.Input.mapOptionalInputValue<
            List<A2AFabricSpecificLocationDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            locationDetails,
            (value) =>
                pulumi.Input.encodeList<
                  A2AFabricSpecificLocationDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'zones':
          ?pulumi.Input.mapOptionalInputValue<
            List<A2AZoneDetailsResponse>,
            List<Map<String, dynamic>>
          >(
            zones,
            (value) =>
                pulumi.Input.encodeList<
                  A2AZoneDetailsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      containerIds: pulumi.decodeOptionalInput(
        map['containerIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      extendedLocations: pulumi.decodeOptionalInput(
        map['extendedLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          A2AExtendedLocationDetailsResponse.fromMap,
        ),
      ),
      instanceType: pulumi.decodeInput(
        map['instanceType'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      locationDetails: pulumi.decodeOptionalInput(
        map['locationDetails'],
        (value) => pulumi.decodeObjectList(
          value,
          A2AFabricSpecificLocationDetailsResponse.fromMap,
        ),
      ),
      zones: pulumi.decodeOptionalInput(
        map['zones'],
        (value) =>
            pulumi.decodeObjectList(value, A2AZoneDetailsResponse.fromMap),
      ),
    );
  }
}
