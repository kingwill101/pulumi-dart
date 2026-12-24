// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'iot_event_hub_ingestion_endpoint_configuration_response.dart';
import 'iot_mapping_properties_response.dart';
import 'service_managed_identity_response_identity.dart';
import 'system_data_response.dart';

/// Result data returned by getIotConnector.
class const GetIotConnectorResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Device Mappings.
  final IotMappingPropertiesResponse? deviceMapping,

  /// An etag associated with the resource, used for optimistic concurrency when editing it.
  final String? etag,

  /// The resource identifier.
  final String? id,

  /// Setting indicating whether the service has a managed identity associated with it.
  final ServiceManagedIdentityResponseIdentity? identity,

  /// Source configuration.
  final IotEventHubIngestionEndpointConfigurationResponse?
  ingestionEndpointConfiguration,

  /// The resource location.
  final String? location,

  /// The resource name.
  final String? name,

  /// The provisioning state.
  final String? provisioningState,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'deviceMapping': ?deviceMapping?.toMap(),
      'etag': ?etag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'ingestionEndpointConfiguration': ?ingestionEndpointConfiguration
          ?.toMap(),
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      deviceMapping: pulumi.decodeNullableObject(
        map['deviceMapping'],
        IotMappingPropertiesResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ServiceManagedIdentityResponseIdentity.fromMap,
      ),
      ingestionEndpointConfiguration: pulumi.decodeNullableObject(
        map['ingestionEndpointConfiguration'],
        IotEventHubIngestionEndpointConfigurationResponse.fromMap,
      ),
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
    );
  }
}
