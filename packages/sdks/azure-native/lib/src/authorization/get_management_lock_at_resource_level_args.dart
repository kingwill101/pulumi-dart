// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_management_lock_at_resource_level_args_doc}
/// Arguments for getManagementLockAtResourceLevel.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_management_lock_at_resource_level_args_doc}
class const GetManagementLockAtResourceLevelArgs({
  /// The API version to use for this operation.
  required final pulumi.Input<String> apiVersion,

  /// The name of lock.
  required final pulumi.Input<String> lockName,

  /// An extra path parameter needed in some services, like SQL Databases.
  required final pulumi.Input<String> parentResourcePath,

  /// The name of the resource group.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource.
  required final pulumi.Input<String> resourceName,

  /// The namespace of the resource provider.
  required final pulumi.Input<String> resourceProviderNamespace,

  /// The type of the resource.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': apiVersion,
      'lockName': lockName,
      'parentResourcePath': parentResourcePath,
      'resourceGroupName': resourceGroupName,
      'resourceName': resourceName,
      'resourceProviderNamespace': resourceProviderNamespace,
      'resourceType': resourceType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersion: pulumi.decodeInput(map['apiVersion'], pulumi.decodeString),
      lockName: pulumi.decodeInput(map['lockName'], pulumi.decodeString),
      parentResourcePath: pulumi.decodeInput(
        map['parentResourcePath'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      resourceName: pulumi.decodeInput(
        map['resourceName'],
        pulumi.decodeString,
      ),
      resourceProviderNamespace: pulumi.decodeInput(
        map['resourceProviderNamespace'],
        pulumi.decodeString,
      ),
      resourceType: pulumi.decodeInput(
        map['resourceType'],
        pulumi.decodeString,
      ),
    );
  }
}
