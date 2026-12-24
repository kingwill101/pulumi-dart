// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_synapse_get_private_link_hub_args_doc}
/// Arguments for getPrivateLinkHub.
/// {@endtemplate}
/// {@macro pulumi_synapse_get_private_link_hub_args_doc}
class const GetPrivateLinkHubArgs({
  /// Name of the privateLinkHub
  required final pulumi.Input<String> privateLinkHubName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'privateLinkHubName': privateLinkHubName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      privateLinkHubName: pulumi.decodeInput(
        map['privateLinkHubName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
