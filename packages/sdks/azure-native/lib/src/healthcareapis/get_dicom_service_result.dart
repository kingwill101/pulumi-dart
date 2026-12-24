// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cors_configuration_response.dart';
import 'dicom_service_authentication_configuration_response.dart';
import 'encryption_response.dart';
import 'private_endpoint_connection_response.dart';
import 'service_managed_identity_response_identity.dart';
import 'storage_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getDicomService.
class const GetDicomServiceResult({
  /// Dicom Service authentication configuration.
  final DicomServiceAuthenticationConfigurationResponse?
  authenticationConfiguration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Dicom Service Cors configuration.
  final CorsConfigurationResponse? corsConfiguration,

  /// If data partitions is enabled or not.
  final bool? enableDataPartitions,

  /// The encryption settings of the DICOM service
  final EncryptionResponse? encryption,

  /// An etag associated with the resource, used for optimistic concurrency when editing it.
  final String? etag,

  /// DICOM Service event support status.
  final String? eventState,

  /// The resource identifier.
  final String? id,

  /// Setting indicating whether the service has a managed identity associated with it.
  final ServiceManagedIdentityResponseIdentity? identity,

  /// The resource location.
  final String? location,

  /// The resource name.
  final String? name,

  /// The list of private endpoint connections that are set up for this resource.
  final List<PrivateEndpointConnectionResponse>? privateEndpointConnections,

  /// The provisioning state.
  final String? provisioningState,

  /// Control permission for data plane traffic coming from public networks while private endpoint is enabled.
  final String? publicNetworkAccess,

  /// The url of the Dicom Services.
  final String? serviceUrl,

  /// The configuration of external storage account
  final StorageConfigurationResponse? storageConfiguration,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationConfiguration': ?authenticationConfiguration?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'corsConfiguration': ?corsConfiguration?.toMap(),
      'enableDataPartitions': ?enableDataPartitions,
      'encryption': ?encryption?.toMap(),
      'etag': ?etag,
      'eventState': ?eventState,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'location': ?location,
      'name': ?name,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            PrivateEndpointConnectionResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'publicNetworkAccess': ?publicNetworkAccess,
      'serviceUrl': ?serviceUrl,
      'storageConfiguration': ?storageConfiguration?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationConfiguration: pulumi.decodeNullableObject(
        map['authenticationConfiguration'],
        DicomServiceAuthenticationConfigurationResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      corsConfiguration: pulumi.decodeNullableObject(
        map['corsConfiguration'],
        CorsConfigurationResponse.fromMap,
      ),
      enableDataPartitions: pulumi.decodeOptional(
        map['enableDataPartitions'],
        pulumi.decodeBool,
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      eventState: pulumi.decodeOptional(map['eventState'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ServiceManagedIdentityResponseIdentity.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          PrivateEndpointConnectionResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      publicNetworkAccess: pulumi.decodeOptional(
        map['publicNetworkAccess'],
        pulumi.decodeString,
      ),
      serviceUrl: pulumi.decodeOptional(map['serviceUrl'], pulumi.decodeString),
      storageConfiguration: pulumi.decodeNullableObject(
        map['storageConfiguration'],
        StorageConfigurationResponse.fromMap,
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
    );
  }
}
