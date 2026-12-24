// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'api_resource_backend_service_response.dart';
import 'api_resource_definitions_response.dart';
import 'api_resource_general_information_response.dart';
import 'api_resource_metadata_response.dart';
import 'api_resource_policies_response.dart';
import 'integration_service_environment_managed_api_deployment_parameters_response.dart';
import 'resource_reference_response.dart';

/// Result data returned by getIntegrationServiceEnvironmentManagedApi.
class const GetIntegrationServiceEnvironmentManagedApiResult({
  /// The API definition.
  final String? apiDefinitionUrl,

  /// The api definitions.
  final ApiResourceDefinitionsResponse? apiDefinitions,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// The backend service.
  final ApiResourceBackendServiceResponse? backendService,

  /// The capabilities.
  final List<String>? capabilities,

  /// The category.
  final String? category,

  /// The connection parameters.
  final Map<String, dynamic>? connectionParameters,

  /// The integration service environment managed api deployment parameters.
  final IntegrationServiceEnvironmentManagedApiDeploymentParametersResponse?
  deploymentParameters,

  /// The api general information.
  final ApiResourceGeneralInformationResponse? generalInformation,

  /// The resource id.
  final String? id,

  /// The integration service environment reference.
  final ResourceReferenceResponse? integrationServiceEnvironment,

  /// The resource location.
  final String? location,

  /// The metadata.
  final ApiResourceMetadataResponse? metadata,

  /// Gets the resource name.
  final String? name,

  /// The policies for the API.
  final ApiResourcePoliciesResponse? policies,

  /// The provisioning state.
  final String? provisioningState,

  /// The runtime urls.
  final List<String>? runtimeUrls,

  /// The resource tags.
  final Map<String, String>? tags,

  /// Gets the resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiDefinitionUrl': ?apiDefinitionUrl,
      'apiDefinitions': ?apiDefinitions?.toMap(),
      'azureApiVersion': ?azureApiVersion,
      'backendService': ?backendService?.toMap(),
      'capabilities': ?capabilities,
      'category': ?category,
      'connectionParameters': ?connectionParameters,
      'deploymentParameters': ?deploymentParameters?.toMap(),
      'generalInformation': ?generalInformation?.toMap(),
      'id': ?id,
      'integrationServiceEnvironment': ?integrationServiceEnvironment?.toMap(),
      'location': ?location,
      'metadata': ?metadata?.toMap(),
      'name': ?name,
      'policies': ?policies?.toMap(),
      'provisioningState': ?provisioningState,
      'runtimeUrls': ?runtimeUrls,
      'tags': ?tags,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiDefinitionUrl: pulumi.decodeOptional(
        map['apiDefinitionUrl'],
        pulumi.decodeString,
      ),
      apiDefinitions: pulumi.decodeNullableObject(
        map['apiDefinitions'],
        ApiResourceDefinitionsResponse.fromMap,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      backendService: pulumi.decodeNullableObject(
        map['backendService'],
        ApiResourceBackendServiceResponse.fromMap,
      ),
      capabilities: pulumi.decodeOptional(
        map['capabilities'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      category: pulumi.decodeOptional(map['category'], pulumi.decodeString),
      connectionParameters: pulumi.decodeOptional(
        map['connectionParameters'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      deploymentParameters: pulumi.decodeNullableObject(
        map['deploymentParameters'],
        IntegrationServiceEnvironmentManagedApiDeploymentParametersResponse
            .fromMap,
      ),
      generalInformation: pulumi.decodeNullableObject(
        map['generalInformation'],
        ApiResourceGeneralInformationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      integrationServiceEnvironment: pulumi.decodeNullableObject(
        map['integrationServiceEnvironment'],
        ResourceReferenceResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      metadata: pulumi.decodeNullableObject(
        map['metadata'],
        ApiResourceMetadataResponse.fromMap,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      policies: pulumi.decodeNullableObject(
        map['policies'],
        ApiResourcePoliciesResponse.fromMap,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runtimeUrls: pulumi.decodeOptional(
        map['runtimeUrls'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
