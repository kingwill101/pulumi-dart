// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'contacts_properties_response_antenna_configuration.dart';
import 'contacts_properties_response_contact_profile.dart';
import 'system_data_response.dart';

/// Result data returned by getContact.
class const GetContactResult({
  /// The configuration associated with the allocated antenna.
  final ContactsPropertiesResponseAntennaConfiguration? antennaConfiguration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The reference to the contact profile resource.
  final ContactsPropertiesResponseContactProfile? contactProfile,

  /// Azimuth of the antenna at the end of the contact in decimal degrees.
  final double? endAzimuthDegrees,

  /// Spacecraft elevation above the horizon at contact end.
  final double? endElevationDegrees,

  /// Any error message while scheduling a contact.
  final String? errorMessage,

  /// Azure Ground Station name.
  final String? groundStationName,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// Maximum elevation of the antenna during the contact in decimal degrees.
  final double? maximumElevationDegrees,

  /// The name of the resource
  final String? name,

  /// Reservation end time of a contact (ISO 8601 UTC standard).
  final String? reservationEndTime,

  /// Reservation start time of a contact (ISO 8601 UTC standard).
  final String? reservationStartTime,

  /// Receive end time of a contact (ISO 8601 UTC standard).
  final String? rxEndTime,

  /// Receive start time of a contact (ISO 8601 UTC standard).
  final String? rxStartTime,

  /// Azimuth of the antenna at the start of the contact in decimal degrees.
  final double? startAzimuthDegrees,

  /// Spacecraft elevation above the horizon at contact start.
  final double? startElevationDegrees,

  /// Status of a contact.
  final String? status,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Transmit end time of a contact (ISO 8601 UTC standard).
  final String? txEndTime,

  /// Transmit start time of a contact (ISO 8601 UTC standard).
  final String? txStartTime,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'antennaConfiguration': ?antennaConfiguration?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'contactProfile': ?contactProfile?.toMap(),
      'endAzimuthDegrees': ?endAzimuthDegrees,
      'endElevationDegrees': ?endElevationDegrees,
      'errorMessage': ?errorMessage,
      'groundStationName': ?groundStationName,
      'id': ?id,
      'maximumElevationDegrees': ?maximumElevationDegrees,
      'name': ?name,
      'reservationEndTime': ?reservationEndTime,
      'reservationStartTime': ?reservationStartTime,
      'rxEndTime': ?rxEndTime,
      'rxStartTime': ?rxStartTime,
      'startAzimuthDegrees': ?startAzimuthDegrees,
      'startElevationDegrees': ?startElevationDegrees,
      'status': ?status,
      'systemData': ?systemData?.toMap(),
      'txEndTime': ?txEndTime,
      'txStartTime': ?txStartTime,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      antennaConfiguration: pulumi.decodeNullableObject(
        map['antennaConfiguration'],
        ContactsPropertiesResponseAntennaConfiguration.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      contactProfile: pulumi.decodeNullableObject(
        map['contactProfile'],
        ContactsPropertiesResponseContactProfile.fromMap,
      ),
      endAzimuthDegrees: pulumi.decodeOptional(
        map['endAzimuthDegrees'],
        pulumi.decodeNumber,
      ),
      endElevationDegrees: pulumi.decodeOptional(
        map['endElevationDegrees'],
        pulumi.decodeNumber,
      ),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      groundStationName: pulumi.decodeOptional(
        map['groundStationName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      maximumElevationDegrees: pulumi.decodeOptional(
        map['maximumElevationDegrees'],
        pulumi.decodeNumber,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      reservationEndTime: pulumi.decodeOptional(
        map['reservationEndTime'],
        pulumi.decodeString,
      ),
      reservationStartTime: pulumi.decodeOptional(
        map['reservationStartTime'],
        pulumi.decodeString,
      ),
      rxEndTime: pulumi.decodeOptional(map['rxEndTime'], pulumi.decodeString),
      rxStartTime: pulumi.decodeOptional(
        map['rxStartTime'],
        pulumi.decodeString,
      ),
      startAzimuthDegrees: pulumi.decodeOptional(
        map['startAzimuthDegrees'],
        pulumi.decodeNumber,
      ),
      startElevationDegrees: pulumi.decodeOptional(
        map['startElevationDegrees'],
        pulumi.decodeNumber,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      txEndTime: pulumi.decodeOptional(map['txEndTime'], pulumi.decodeString),
      txStartTime: pulumi.decodeOptional(
        map['txStartTime'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
