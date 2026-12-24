// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_service_endpoint_policy_definition_args_doc}
/// The set of arguments for ServiceEndpointPolicyDefinition.
/// {@endtemplate}
/// {@macro pulumi_network_service_endpoint_policy_definition_args_doc}
class const ServiceEndpointPolicyDefinitionArgs({
  /// A description for this rule. Restricted to 140 chars.
  final pulumi.Input<String?>? description,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// The name of the resource that is unique within a resource group. This name can be used to access the resource.
  final pulumi.Input<String?>? name,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// Service endpoint name.
  final pulumi.Input<String?>? service,

  /// The name of the service endpoint policy definition name.
  final pulumi.Input<String?>? serviceEndpointPolicyDefinitionName,

  /// The name of the service endpoint policy.
  required final pulumi.Input<String> serviceEndpointPolicyName,

  /// A list of service resources.
  final pulumi.Input<List<String>?>? serviceResources,

  /// The type of the resource.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'resourceGroupName': resourceGroupName,
      'service': ?service,
      'serviceEndpointPolicyDefinitionName':
          ?serviceEndpointPolicyDefinitionName,
      'serviceEndpointPolicyName': serviceEndpointPolicyName,
      'serviceResources': ?serviceResources,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      service: pulumi.decodeOptionalInput(map['service'], pulumi.decodeString),
      serviceEndpointPolicyDefinitionName: pulumi.decodeOptionalInput(
        map['serviceEndpointPolicyDefinitionName'],
        pulumi.decodeString,
      ),
      serviceEndpointPolicyName: pulumi.decodeInput(
        map['serviceEndpointPolicyName'],
        pulumi.decodeString,
      ),
      serviceResources: pulumi.decodeOptionalInput(
        map['serviceResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
