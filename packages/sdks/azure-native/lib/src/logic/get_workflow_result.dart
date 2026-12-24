// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'flow_access_control_configuration_response.dart';
import 'flow_endpoints_configuration_response.dart';
import 'managed_service_identity_response.dart';
import 'resource_reference_response.dart';
import 'sku_response.dart';
import 'workflow_parameter_response.dart';

/// Result data returned by getWorkflow.
class const GetWorkflowResult({
  /// The access control configuration.
  final FlowAccessControlConfigurationResponse? accessControl,

  /// Gets the access endpoint.
  final String? accessEndpoint,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// Gets the changed time.
  final String? changedTime,

  /// Gets the created time.
  final String? createdTime,

  /// The definition.
  final dynamic definition,

  /// The endpoints configuration.
  final FlowEndpointsConfigurationResponse? endpointsConfiguration,

  /// The resource id.
  final String? id,

  /// Managed service identity properties.
  final ManagedServiceIdentityResponse? identity,

  /// The integration account.
  final ResourceReferenceResponse? integrationAccount,

  /// The integration service environment.
  final ResourceReferenceResponse? integrationServiceEnvironment,

  /// The resource location.
  final String? location,

  /// Gets the resource name.
  final String? name,

  /// The parameters.
  final Map<String, WorkflowParameterResponse>? parameters,

  /// Gets the provisioning state.
  final String? provisioningState,

  /// The sku.
  final SkuResponse? sku,

  /// The state.
  final String? state,

  /// The resource tags.
  final Map<String, String>? tags,

  /// Gets the resource type.
  final String? type,

  /// Gets the version.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessControl': ?accessControl?.toMap(),
      'accessEndpoint': ?accessEndpoint,
      'azureApiVersion': ?azureApiVersion,
      'changedTime': ?changedTime,
      'createdTime': ?createdTime,
      'definition': ?definition,
      'endpointsConfiguration': ?endpointsConfiguration?.toMap(),
      'id': ?id,
      'identity': ?identity?.toMap(),
      'integrationAccount': ?integrationAccount?.toMap(),
      'integrationServiceEnvironment': ?integrationServiceEnvironment?.toMap(),
      'location': ?location,
      'name': ?name,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeMapValues<
            WorkflowParameterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'sku': ?sku?.toMap(),
      'state': ?state,
      'tags': ?tags,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessControl: pulumi.decodeNullableObject(
        map['accessControl'],
        FlowAccessControlConfigurationResponse.fromMap,
      ),
      accessEndpoint: pulumi.decodeOptional(
        map['accessEndpoint'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      changedTime: pulumi.decodeOptional(
        map['changedTime'],
        pulumi.decodeString,
      ),
      createdTime: pulumi.decodeOptional(
        map['createdTime'],
        pulumi.decodeString,
      ),
      definition: pulumi.decodeOptional(map['definition'], (value) => value),
      endpointsConfiguration: pulumi.decodeNullableObject(
        map['endpointsConfiguration'],
        FlowEndpointsConfigurationResponse.fromMap,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      integrationAccount: pulumi.decodeNullableObject(
        map['integrationAccount'],
        ResourceReferenceResponse.fromMap,
      ),
      integrationServiceEnvironment: pulumi.decodeNullableObject(
        map['integrationServiceEnvironment'],
        ResourceReferenceResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, WorkflowParameterResponse.fromMap),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeNullableObject(map['sku'], SkuResponse.fromMap),
      state: pulumi.decodeOptional(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
