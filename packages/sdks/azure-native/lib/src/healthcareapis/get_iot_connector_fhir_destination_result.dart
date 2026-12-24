// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iot_mapping_properties_response.dart';
import 'system_data_response.dart';

/// Result data returned by getIotConnectorFhirDestination.
class const GetIotConnectorFhirDestinationResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// An etag associated with the resource, used for optimistic concurrency when editing it.
  final String? etag,

  /// FHIR Mappings
  final IotMappingPropertiesResponse? fhirMapping,

  /// Fully qualified resource id of the FHIR service to connect to.
  final String? fhirServiceResourceId,

  /// The resource identifier.
  final String? id,

  /// The resource location.
  final String? location,

  /// The resource name.
  final String? name,

  /// Determines how resource identity is resolved on the destination.
  final String? resourceIdentityResolutionType,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// The resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'etag': ?etag,
      'fhirMapping': ?fhirMapping?.toMap(),
      'fhirServiceResourceId': ?fhirServiceResourceId,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'resourceIdentityResolutionType': ?resourceIdentityResolutionType,
      'systemData': ?systemData?.toMap(),
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      fhirMapping: pulumi.decodeNullableObject(
        map['fhirMapping'],
        IotMappingPropertiesResponse.fromMap,
      ),
      fhirServiceResourceId: pulumi.decodeOptional(
        map['fhirServiceResourceId'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceIdentityResolutionType: pulumi.decodeOptional(
        map['resourceIdentityResolutionType'],
        pulumi.decodeString,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
