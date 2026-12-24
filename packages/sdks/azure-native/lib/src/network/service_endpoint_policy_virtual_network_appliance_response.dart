// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_endpoint_policy_definition_virtual_network_appliance_response.dart';
import 'subnet_response.dart';

/// Service End point policy resource.
class const ServiceEndpointPolicyVirtualNetworkApplianceResponse({
  /// A collection of contextual service endpoint policy.
  final pulumi.Input<List<String>?>? contextualServiceEndpointPolicies,

  /// A unique read-only string that changes whenever the resource is updated.
  required final pulumi.Input<String> etag,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Kind of service endpoint policy. This is metadata used for the Azure portal experience.
  required final pulumi.Input<String> kind,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// Resource name.
  required final pulumi.Input<String> name,

  /// The provisioning state of the service endpoint policy resource.
  required final pulumi.Input<String> provisioningState,

  /// The resource GUID property of the service endpoint policy resource.
  required final pulumi.Input<String> resourceGuid,

  /// The alias indicating if the policy belongs to a service
  final pulumi.Input<String?>? serviceAlias,

  /// A collection of service endpoint policy definitions of the service endpoint policy.
  final pulumi.Input<
    List<ServiceEndpointPolicyDefinitionVirtualNetworkApplianceResponse>?
  >?
  serviceEndpointPolicyDefinitions,

  /// A collection of references to subnets.
  required final pulumi.Input<List<SubnetResponse>> subnets,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Resource type.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextualServiceEndpointPolicies': ?contextualServiceEndpointPolicies,
      'etag': etag,
      'id': ?id,
      'kind': kind,
      'location': ?location,
      'name': name,
      'provisioningState': provisioningState,
      'resourceGuid': resourceGuid,
      'serviceAlias': ?serviceAlias,
      'serviceEndpointPolicyDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<
              ServiceEndpointPolicyDefinitionVirtualNetworkApplianceResponse
            >,
            List<Map<String, dynamic>>
          >(
            serviceEndpointPolicyDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceEndpointPolicyDefinitionVirtualNetworkApplianceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'subnets':
          pulumi.Input.mapInputValue<
            List<SubnetResponse>,
            List<Map<String, dynamic>>
          >(
            subnets,
            (value) =>
                pulumi.Input.encodeList<SubnetResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tags': ?tags,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextualServiceEndpointPolicies: pulumi.decodeOptionalInput(
        map['contextualServiceEndpointPolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      etag: pulumi.decodeInput(map['etag'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      provisioningState: pulumi.decodeInput(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      resourceGuid: pulumi.decodeInput(
        map['resourceGuid'],
        pulumi.decodeString,
      ),
      serviceAlias: pulumi.decodeOptionalInput(
        map['serviceAlias'],
        pulumi.decodeString,
      ),
      serviceEndpointPolicyDefinitions: pulumi.decodeOptionalInput(
        map['serviceEndpointPolicyDefinitions'],
        (value) => pulumi.decodeObjectList(
          value,
          ServiceEndpointPolicyDefinitionVirtualNetworkApplianceResponse
              .fromMap,
        ),
      ),
      subnets: pulumi.decodeInput(
        map['subnets'],
        (value) => pulumi.decodeObjectList(value, SubnetResponse.fromMap),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
