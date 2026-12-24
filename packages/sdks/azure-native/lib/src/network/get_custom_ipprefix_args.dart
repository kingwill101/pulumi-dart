// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_network_get_custom_ipprefix_args_doc}
/// Arguments for getCustomIPPrefix.
/// {@endtemplate}
/// {@macro pulumi_network_get_custom_ipprefix_args_doc}
class const GetCustomIPPrefixArgs({
  /// The name of the custom IP prefix.
  required final pulumi.Input<String> customIpPrefixName,

  /// Expands referenced resources.
  final pulumi.Input<String?>? expand,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'customIpPrefixName': customIpPrefixName,
      'expand': ?expand,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      customIpPrefixName: pulumi.decodeInput(
        map['customIpPrefixName'],
        pulumi.decodeString,
      ),
      expand: pulumi.decodeOptionalInput(map['expand'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
