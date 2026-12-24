// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_public_ip_prefix_get_public_ip_prefix_args_doc}
/// Arguments for getPublicIpPrefix.
/// {@endtemplate}
/// {@macro pulumi_network_get_public_ip_prefix_get_public_ip_prefix_args_doc}
class const GetPublicIpPrefixArgs({
  /// Specifies the name of the public IP prefix.
  required final pulumi.Input<String> name,

  /// Specifies the name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': name,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
