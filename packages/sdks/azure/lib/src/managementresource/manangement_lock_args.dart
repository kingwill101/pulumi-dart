// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_managementresource_manangement_lock_manangement_lock_args_doc}
/// The set of arguments for ManangementLock.
/// {@endtemplate}
/// {@macro pulumi_managementresource_manangement_lock_manangement_lock_args_doc}
class const ManangementLockArgs({
  /// Specifies the Level to be used for this Lock. Possible values are `CanNotDelete` and `ReadOnly`. Changing this forces a new resource to be created.
  ///
  /// &gt; **Note:** `CanNotDelete` means authorized users are able to read and modify the resources, but not delete. `ReadOnly` means authorized users can only read from a resource, but they can't modify or delete it.
  required final pulumi.Input<String> lockLevel,

  /// Specifies the name of the Management Lock. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// Specifies some notes about the lock. Maximum of 512 characters. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? notes,

  /// Specifies the scope at which the Management Lock should be created. Changing this forces a new resource to be created.
  required final pulumi.Input<String> scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lockLevel': lockLevel,
      'name': ?name,
      'notes': ?notes,
      'scope': scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lockLevel: pulumi.decodeInput(map['lockLevel'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      notes: pulumi.decodeOptionalInput(map['notes'], pulumi.decodeString),
      scope: pulumi.decodeInput(map['scope'], pulumi.decodeString),
    );
  }
}
