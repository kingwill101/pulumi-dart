// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_service_endpoint_policy_definition_args_doc}
/// Arguments for getServiceEndpointPolicyDefinition.
/// {@endtemplate}
/// {@macro pulumi_network_get_service_endpoint_policy_definition_args_doc}
class const GetServiceEndpointPolicyDefinitionArgs({
  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the service endpoint policy definition name.
  required final pulumi.Input<String> serviceEndpointPolicyDefinitionName,

  /// The name of the service endpoint policy name.
  required final pulumi.Input<String> serviceEndpointPolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'serviceEndpointPolicyDefinitionName':
          serviceEndpointPolicyDefinitionName,
      'serviceEndpointPolicyName': serviceEndpointPolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceEndpointPolicyDefinitionName: pulumi.decodeInput(
        map['serviceEndpointPolicyDefinitionName'],
        pulumi.decodeString,
      ),
      serviceEndpointPolicyName: pulumi.decodeInput(
        map['serviceEndpointPolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
