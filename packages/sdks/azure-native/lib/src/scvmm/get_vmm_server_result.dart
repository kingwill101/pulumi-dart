// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'extended_location_response.dart';
import 'system_data_response.dart';
import 'vmmserver_properties_response_credentials.dart';

/// Result data returned by getVmmServer.
class const GetVmmServerResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets or sets the connection status to the vmmServer.
  final String? connectionStatus,

  /// Credentials to connect to VMMServer.
  final VMMServerPropertiesResponseCredentials? credentials,

  /// Gets or sets any error message if connection to vmmServer is having any issue.
  final String? errorMessage,

  /// The extended location.
  final ExtendedLocationResponse? extendedLocation,

  /// Fqdn is the hostname/ip of the vmmServer.
  final String? fqdn,

  /// Resource Id
  final String? id,

  /// Gets or sets the location.
  final String? location,

  /// Resource Name
  final String? name,

  /// Port is the port on which the vmmServer is listening.
  final int? port,

  /// Gets or sets the provisioning state.
  final String? provisioningState,

  /// The system data.
  final SystemDataResponse? systemData,

  /// Resource tags
  final Map<String, String>? tags,

  /// Resource Type
  final String? type,

  /// Unique ID of vmmServer.
  final String? uuid,

  /// Version is the version of the vmmSever.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'connectionStatus': ?connectionStatus,
      'credentials': ?credentials?.toMap(),
      'errorMessage': ?errorMessage,
      'extendedLocation': ?extendedLocation?.toMap(),
      'fqdn': ?fqdn,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'port': ?port,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
      'uuid': ?uuid,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      connectionStatus: pulumi.decodeOptional(
        map['connectionStatus'],
        pulumi.decodeString,
      ),
      credentials: pulumi.decodeNullableObject(
        map['credentials'],
        VMMServerPropertiesResponseCredentials.fromMap,
      ),
      errorMessage: pulumi.decodeOptional(
        map['errorMessage'],
        pulumi.decodeString,
      ),
      extendedLocation: pulumi.decodeNullableObject(
        map['extendedLocation'],
        ExtendedLocationResponse.fromMap,
      ),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      port: pulumi.decodeOptional(map['port'], pulumi.decodeInt),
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
      uuid: pulumi.decodeOptional(map['uuid'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
