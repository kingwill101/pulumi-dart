// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_ip_community_args_doc}
/// Arguments for getIpCommunity.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_ip_community_args_doc}
class const GetIpCommunityArgs({
  /// Name of the IP Community.
  required final pulumi.Input<String> ipCommunityName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipCommunityName': ipCommunityName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipCommunityName: pulumi.decodeInput(
        map['ipCommunityName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
