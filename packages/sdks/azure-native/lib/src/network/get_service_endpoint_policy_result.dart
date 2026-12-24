// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_endpoint_policy_definition_response.dart';
import 'subnet_response.dart';

/// Result data returned by getServiceEndpointPolicy.
class const GetServiceEndpointPolicyResult({
  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// A collection of contextual service endpoint policy.
  final List<String>? contextualServiceEndpointPolicies,

  /// A unique read-only string that changes whenever the resource is updated.
  final String? etag,

  /// Resource ID.
  final String? id,

  /// Kind of service endpoint policy. This is metadata used for the Azure portal experience.
  final String? kind,

  /// Resource location.
  final String? location,

  /// Resource name.
  final String? name,

  /// The provisioning state of the service endpoint policy resource.
  final String? provisioningState,

  /// The resource GUID property of the service endpoint policy resource.
  final String? resourceGuid,

  /// The alias indicating if the policy belongs to a service
  final String? serviceAlias,

  /// A collection of service endpoint policy definitions of the service endpoint policy.
  final List<ServiceEndpointPolicyDefinitionResponse>?
  serviceEndpointPolicyDefinitions,

  /// A collection of references to subnets.
  final List<SubnetResponse>? subnets,

  /// Resource tags.
  final Map<String, String>? tags,

  /// Resource type.
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'azureApiVersion': ?azureApiVersion,
      'contextualServiceEndpointPolicies': ?contextualServiceEndpointPolicies,
      'etag': ?etag,
      'id': ?id,
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'provisioningState': ?provisioningState,
      'resourceGuid': ?resourceGuid,
      'serviceAlias': ?serviceAlias,
      'serviceEndpointPolicyDefinitions':
          ?switch (serviceEndpointPolicyDefinitions) {
            null => null,
            final guardedValue =>
              pulumi.Input.encodeList<
                ServiceEndpointPolicyDefinitionResponse,
                Map<String, dynamic>
              >(guardedValue, (value) => value.toMap()),
          },
      'subnets': ?switch (subnets) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<SubnetResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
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
      contextualServiceEndpointPolicies: pulumi.decodeOptional(
        map['contextualServiceEndpointPolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeOptional(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeOptional(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      serviceAlias: pulumi.decodeOptional(
        map['serviceAlias'],
        pulumi.decodeString,
      ),
      serviceEndpointPolicyDefinitions: pulumi.decodeOptional(
        map['serviceEndpointPolicyDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceEndpointPolicyDefinitionResponse.fromMap,
        ),
      ),
      subnets: pulumi.decodeOptional(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, SubnetResponse.fromMap),
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
