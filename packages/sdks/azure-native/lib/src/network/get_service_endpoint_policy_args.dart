// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_service_endpoint_policy_args_doc}
/// Arguments for getServiceEndpointPolicy.
/// {@endtemplate}
/// {@macro pulumi_network_get_service_endpoint_policy_args_doc}
class const GetServiceEndpointPolicyArgs({
  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the service endpoint policy.
  required final pulumi.Input<String> serviceEndpointPolicyName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
      'serviceEndpointPolicyName': serviceEndpointPolicyName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      serviceEndpointPolicyName: pulumi.decodeInput(
        map['serviceEndpointPolicyName'],
        pulumi.decodeString,
      ),
    );
  }
}
