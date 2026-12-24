// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAvailabilitySet.
class const GetAvailabilitySetResult({
  /// Name of the availability set.
  final String? availabilitySetName,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Resource Id
  final String? id,

  /// Gets or sets the location.
  final String? location,

  /// Resource Name
  final String? name,

  /// Gets or sets the provisioning state.
  final String? provisioningState,

  /// The system data.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource Type
  final String? type,

  /// ARM Id of the vmmServer resource in which this resource resides.
  final String? vmmServerId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'availabilitySetName': ?availabilitySetName,
      'azureApiVersion': ?azureApiVersion,
      'extendedLocation': ?extendedLocation?.toMap(),
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'vmmServerId': ?vmmServerId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      availabilitySetName: pulumi.decodeOptional(
        map['availabilitySetName'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      vmmServerId: pulumi.decodeOptional(
        map['vmmServerId'],
        pulumi.decodeString,
      ),
    );
  }
}
