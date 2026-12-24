// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_policy_properties.dart';

/// {@template pulumi_network_connection_policy_args_doc}
/// The set of arguments for ConnectionPolicy.
/// {@endtemplate}
/// {@macro pulumi_network_connection_policy_args_doc}
class const ConnectionPolicyArgs({
  /// The name of the ConnectionPolicy that is unique within a VirtualHub. This name can be used to access the resource.
  final pulumi.Input<String?>? connectionPolicyName,

  /// Resource ID.
  final pulumi.Input<String?>? id,

  /// Properties of the ConnectionPolicy resource.
  final pulumi.Input<ConnectionPolicyProperties?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the VirtualHub.
  required final pulumi.Input<String> virtualHubName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connectionPolicyName': ?connectionPolicyName,
      'id': ?id,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectionPolicyProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'virtualHubName': virtualHubName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connectionPolicyName: pulumi.decodeOptionalInput(
        map['connectionPolicyName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ConnectionPolicyProperties.fromMap,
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
