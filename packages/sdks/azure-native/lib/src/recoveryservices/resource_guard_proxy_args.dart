// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_guard_proxy_base.dart';

/// {@template pulumi_recoveryservices_resource_guard_proxy_args_doc}
/// The set of arguments for ResourceGuardProxy.
/// {@endtemplate}
/// {@macro pulumi_recoveryservices_resource_guard_proxy_args_doc}
class const ResourceGuardProxyArgs({
  /// Optional ETag.
  final pulumi.Input<String?>? eTag,

  /// Resource location.
  final pulumi.Input<String?>? location,

  /// ResourceGuardProxyBaseResource properties
  final pulumi.Input<ResourceGuardProxyBase?>? properties,

  /// The name of the resource group where the recovery services vault is present.
  required final pulumi.Input<String> resourceGroupName,
  final pulumi.Input<String?>? resourceGuardProxyName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The name of the recovery services vault.
  required final pulumi.Input<String> vaultName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'location': ?location,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceGuardProxyBase,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'resourceGuardProxyName': ?resourceGuardProxyName,
      'tags': ?tags,
      'vaultName': vaultName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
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
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vaultName: pulumi.decodeInput(map['vaultName'], pulumi.decodeString),
    );
  }
}
