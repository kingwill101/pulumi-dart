// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_connection_policy_args_doc}
/// Arguments for getConnectionPolicy.
/// {@endtemplate}
/// {@macro pulumi_network_get_connection_policy_args_doc}
class const GetConnectionPolicyArgs({
  /// The name of the ConnectionPolicy that is unique within a VirtualHub. This name can be used to access the resource.
  required final pulumi.Input<String> connectionPolicyName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VirtualHub.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionPolicyName': connectionPolicyName,
      'resourceGroupName': resourceGroupName,
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionPolicyName: pulumi.decodeInput(
        map['connectionPolicyName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      virtualHubName: pulumi.decodeInput(
        map['virtualHubName'],
        pulumi.decodeString,
      ),
    );
  }
}
