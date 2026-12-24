// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'management_lock_owner.dart';

/// {@template pulumi_authorization_management_lock_by_scope_args_doc}
/// The set of arguments for ManagementLockByScope.
/// {@endtemplate}
/// {@macro pulumi_authorization_management_lock_by_scope_args_doc}
class const ManagementLockByScopeArgs({
  /// The level of the lock. Possible values are: NotSpecified, CanNotDelete, ReadOnly. CanNotDelete means authorized users are able to read and modify the resources, but not delete. ReadOnly means authorized users can only read from a resource, but they can't modify or delete it.
  required final pulumi.Input<dynamic> level,

  /// The name of lock.
  final pulumi.Input<String?>? lockName,

  /// Notes about the lock. Maximum of 512 characters.
  final pulumi.Input<String?>? notes,

  /// The owners of the lock.
  final pulumi.Input<List<ManagementLockOwner>?>? owners,

  /// The scope for the lock. When providing a scope for the assignment, use '/subscriptions/{subscriptionId}' for subscriptions, '/subscriptions/{subscriptionId}/resourcegroups/{resourceGroupName}' for resource groups, and '/subscriptions/{subscriptionId}/resourcegroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{parentResourcePathIfPresent}/{resourceType}/{resourceName}' for resources.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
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
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
