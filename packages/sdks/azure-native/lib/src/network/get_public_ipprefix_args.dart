// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_public_ipprefix_args_doc}
/// Arguments for getPublicIPPrefix.
/// {@endtemplate}
/// {@macro pulumi_network_get_public_ipprefix_args_doc}
class const GetPublicIPPrefixArgs({
  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// The name of the public IP prefix.
  required final pulumi.Input<String> publicIpPrefixName,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'expand': ?expand,
      'publicIpPrefixName': publicIpPrefixName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      publicIpPrefixName: pulumi.decodeInput(
        map['publicIpPrefixName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
