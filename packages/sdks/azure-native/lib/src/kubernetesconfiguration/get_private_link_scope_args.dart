// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_kubernetesconfiguration_get_private_link_scope_args_doc}
/// Arguments for getPrivateLinkScope.
/// {@endtemplate}
/// {@macro pulumi_kubernetesconfiguration_get_private_link_scope_args_doc}
class const GetPrivateLinkScopeArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the Azure Arc PrivateLinkScope resource.
  required final pulumi.Input<String> scopeName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'scopeName': scopeName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      scopeName: pulumi.decodeInput(map['scopeName'], pulumi.decodeString),
    );
  }
}
