// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managednetworkfabric_get_ip_extended_community_args_doc}
/// Arguments for getIpExtendedCommunity.
/// {@endtemplate}
/// {@macro pulumi_managednetworkfabric_get_ip_extended_community_args_doc}
class const GetIpExtendedCommunityArgs({
  /// Name of the IP Extended Community.
  required final pulumi.Input<String> ipExtendedCommunityName,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipExtendedCommunityName': ipExtendedCommunityName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipExtendedCommunityName: pulumi.decodeInput(
        map['ipExtendedCommunityName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
