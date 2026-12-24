// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'encryption_response.dart';
import 'fhir_service_acr_configuration_response.dart';
import 'fhir_service_authentication_configuration_response.dart';
import 'fhir_service_cors_configuration_response.dart';
import 'fhir_service_export_configuration_response.dart';
import 'fhir_service_import_configuration_response.dart';
import 'implementation_guides_configuration_response.dart';
import 'private_endpoint_connection_response.dart';
import 'resource_version_policy_configuration_response.dart';
import 'service_managed_identity_response_identity.dart';
import 'system_data_response.dart';

/// Result data returned by getFhirService.
class const GetFhirServiceResult({
  /// Fhir Service Azure container registry configuration.
  final FhirServiceAcrConfigurationResponse? acrConfiguration,

  /// Fhir Service authentication configuration.
  final FhirServiceAuthenticationConfigurationResponse?
  authenticationConfiguration,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Fhir Service Cors configuration.
  final FhirServiceCorsConfigurationResponse? corsConfiguration,

  /// The encryption settings of the FHIR service
  final EncryptionResponse? encryption,

  /// An etag associated with the resource, used for optimistic concurrency when editing it.
  final String? etag,

  /// Fhir Service event support status.
  final String? eventState,

  /// Fhir Service export configuration.
  final FhirServiceExportConfigurationResponse? exportConfiguration,

  /// The resource identifier.
  final String? id,

  /// Setting indicating whether the service has a managed identity associated with it.
  final ServiceManagedIdentityResponseIdentity? identity,

  /// Implementation Guides configuration.
  final ImplementationGuidesConfigurationResponse?
  implementationGuidesConfiguration,

  /// Fhir Service import configuration.
  final FhirServiceImportConfigurationResponse? importConfiguration,

  /// The kind of the service.
  final String? kind,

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

  /// Determines tracking of history for resources.
  final ResourceVersionPolicyConfigurationResponse?
  resourceVersionPolicyConfiguration,

  /// Metadata pertaining to creation and last modification of the resource.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acrConfiguration': ?acrConfiguration?.toMap(),
      'authenticationConfiguration': ?authenticationConfiguration?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'corsConfiguration': ?corsConfiguration?.toMap(),
      'encryption': ?encryption?.toMap(),
      'etag': ?etag,
      'eventState': ?eventState,
      'exportConfiguration': ?exportConfiguration?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'implementationGuidesConfiguration': ?implementationGuidesConfiguration
          ?.toMap(),
      'importConfiguration': ?importConfiguration?.toMap(),
      'kind': ?kind,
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
      'resourceVersionPolicyConfiguration': ?resourceVersionPolicyConfiguration
          ?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acrConfiguration: pulumi.decodeNullableObject(
        map['acrConfiguration'],
        FhirServiceAcrConfigurationResponse.fromMap,
      ),
      authenticationConfiguration: pulumi.decodeNullableObject(
        map['authenticationConfiguration'],
        FhirServiceAuthenticationConfigurationResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      corsConfiguration: pulumi.decodeNullableObject(
        map['corsConfiguration'],
        FhirServiceCorsConfigurationResponse.fromMap,
      ),
      encryption: pulumi.decodeNullableObject(
        map['encryption'],
        EncryptionResponse.fromMap,
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      eventState: pulumi.decodeOptional(map['eventState'], pulumi.decodeString),
      exportConfiguration: pulumi.decodeNullableObject(
        map['exportConfiguration'],
        FhirServiceExportConfigurationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ServiceManagedIdentityResponseIdentity.fromMap,
      ),
      implementationGuidesConfiguration: pulumi.decodeNullableObject(
        map['implementationGuidesConfiguration'],
        ImplementationGuidesConfigurationResponse.fromMap,
      ),
      importConfiguration: pulumi.decodeNullableObject(
        map['importConfiguration'],
        FhirServiceImportConfigurationResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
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
      resourceVersionPolicyConfiguration: pulumi.decodeNullableObject(
        map['resourceVersionPolicyConfiguration'],
        ResourceVersionPolicyConfigurationResponse.fromMap,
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
