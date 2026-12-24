// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_lock_owner.dart';

/// {@template pulumi_authorization_management_lock_at_resource_level_args_doc}
/// The set of arguments for ManagementLockAtResourceLevel.
/// {@endtemplate}
/// {@macro pulumi_authorization_management_lock_at_resource_level_args_doc}
class const ManagementLockAtResourceLevelArgs({
  /// The API version to use for this operation.
  required final pulumi.Input<String> apiVersion,

  /// The level of the lock. Possible values are: NotSpecified, CanNotDelete, ReadOnly. CanNotDelete means authorized users are able to read and modify the resources, but not delete. ReadOnly means authorized users can only read from a resource, but they can't modify or delete it.
  required final pulumi.Input<dynamic> level,

  /// The name of lock. The lock name can be a maximum of 260 characters. It cannot contain &lt;, &gt; %, &, :, \, ?, /, or any control characters.
  final pulumi.Input<String?>? lockName,

  /// Notes about the lock. Maximum of 512 characters.
  final pulumi.Input<String?>? notes,

  /// The owners of the lock.
  final pulumi.Input<List<ManagementLockOwner>?>? owners,

  /// The parent resource identity.
  required final pulumi.Input<String> parentResourcePath,

  /// The name of the resource group containing the resource to lock.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the resource to lock.
  required final pulumi.Input<String> resourceName,

  /// The resource provider namespace of the resource to lock.
  required final pulumi.Input<String> resourceProviderNamespace,

  /// The resource type of the resource to lock.
  required final pulumi.Input<String> resourceType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersion': apiVersion,
      'level': level,
      'lockName': ?lockName,
      'notes': ?notes,
      'owners':
          ?pulumi.Input.mapOptionalInputValue<
            List<ManagementLockOwner>,
            List<Map<String, dynamic>>
          >(
            owners,
            (value) =>
                pulumi.Input.encodeList<
                  ManagementLockOwner,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      level: pulumi.decodeInput(map['level'], (value) => value),
      lockName: pulumi.decodeOptionalInput(
        map['lockName'],
        pulumi.decodeString,
      ),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      owners: pulumi.decodeOptionalInput(
        map['owners'],
        (value) => pulumi.decodeObjectList(value, ManagementLockOwner.fromMap),
      ),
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
