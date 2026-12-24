// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataprotection_get_dpp_resource_guard_proxy_args_doc}
/// Arguments for getDppResourceGuardProxy.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_get_dpp_resource_guard_proxy_args_doc}
class const GetDppResourceGuardProxyArgs({
  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// name of the resource guard proxy
  required final pulumi.Input<String> resourceGuardProxyName,

  /// The name of the backup vault.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'resourceGroupName': resourceGroupName,
      'resourceGuardProxyName': resourceGuardProxyName,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceGuardProxyName: pulumi.decodeInput(
        map['resourceGuardProxyName'],
        pulumi.decodeString,
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
