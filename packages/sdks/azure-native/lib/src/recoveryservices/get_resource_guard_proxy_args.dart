// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_recoveryservices_get_resource_guard_proxy_args_doc}
/// Arguments for getResourceGuardProxy.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_get_resource_guard_proxy_args_doc}
class const GetResourceGuardProxyArgs({
  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,
  required final pulumi.Input<String> resourceGuardProxyName,

  /// The name of the recovery services vault.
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
