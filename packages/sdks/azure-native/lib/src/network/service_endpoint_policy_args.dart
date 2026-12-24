// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_endpoint_policy_definition.dart';

/// {@template pulumi_network_service_endpoint_policy_args_doc}
/// The set of arguments for ServiceEndpointPolicy.
/// {@endtemplate}
/// {@macro pulumi_network_service_endpoint_policy_args_doc}
class const ServiceEndpointPolicyArgs({
  /// A collection of contextual service endpoint policy.
  final pulumi.Input<List<String>?>? contextualServiceEndpointPolicies,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The alias indicating if the policy belongs to a service
  final pulumi.Input<String?>? serviceAlias,

  /// A collection of service endpoint policy definitions of the service endpoint policy.
  /// These are also available as standalone resources. Do not mix inline and standalone resource as they will conflict with each other, leading to resources deletion.
  final pulumi.Input<List<ServiceEndpointPolicyDefinition>?>?
  serviceEndpointPolicyDefinitions,

  /// The name of the service endpoint policy.
  final pulumi.Input<String?>? serviceEndpointPolicyName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'contextualServiceEndpointPolicies': ?contextualServiceEndpointPolicies,
      'id': ?id,
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'serviceAlias': ?serviceAlias,
      'serviceEndpointPolicyDefinitions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ServiceEndpointPolicyDefinition>,
            List<Map<String, dynamic>>
          >(
            serviceEndpointPolicyDefinitions,
            (value) =>
                pulumi.Input.encodeList<
                  ServiceEndpointPolicyDefinition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceEndpointPolicyName': ?serviceEndpointPolicyName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      contextualServiceEndpointPolicies: pulumi.decodeOptionalInput(
        map['contextualServiceEndpointPolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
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
          ServiceEndpointPolicyDefinition.fromMap,
        ),
      ),
      serviceEndpointPolicyName: pulumi.decodeOptionalInput(
        map['serviceEndpointPolicyName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
