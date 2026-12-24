// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_guard_proxy_base.dart';

/// {@template pulumi_dataprotection_dpp_resource_guard_proxy_args_doc}
/// The set of arguments for DppResourceGuardProxy.
/// {@endtemplate}
/// {@macro pulumi_dataprotection_dpp_resource_guard_proxy_args_doc}
class const DppResourceGuardProxyArgs({
  /// ResourceGuardProxyBaseResource properties
  final pulumi.Input<ResourceGuardProxyBase?>? properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// name of the resource guard proxy
  final pulumi.Input<String?>? resourceGuardProxyName,

  /// The name of the backup vault.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceGuardProxyBase,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceGuardProxyName': ?resourceGuardProxyName,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        ResourceGuardProxyBase.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceGuardProxyName: pulumi.decodeOptionalInput(
        map['resourceGuardProxyName'],
        pulumi.decodeString,
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
