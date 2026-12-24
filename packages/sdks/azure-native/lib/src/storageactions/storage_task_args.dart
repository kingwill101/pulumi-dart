// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'managed_service_identity.dart';
import 'storage_task_action.dart';

/// {@template pulumi_storageactions_storage_task_args_doc}
/// The set of arguments for StorageTask.
/// {@endtemplate}
/// {@macro pulumi_storageactions_storage_task_args_doc}
class const StorageTaskArgs({
  /// The storage task action that is executed
  required final pulumi.Input<StorageTaskAction> action,

  /// Text that describes the purpose of the storage task
  required final pulumi.Input<String> description,

  /// Storage Task is enabled when set to true and disabled when set to false
  required final pulumi.Input<bool> enabled,

  /// The managed service identity of the resource.
  required final pulumi.Input<ManagedServiceIdentity> identity,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the storage task within the specified resource group. Storage task names must be between 3 and 18 characters in length and use numbers and lower-case letters only.
  final pulumi.Input<String?>? storageTaskName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action':
          pulumi.Input.mapInputValue<StorageTaskAction, Map<String, dynamic>>(
            action,
            (value) => value.toMap(),
          ),
      'description': description,
      'enabled': enabled,
      'identity':
          pulumi.Input.mapInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'storageTaskName': ?storageTaskName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeObjectInput(
        map['action'],
        StorageTaskAction.fromMap,
      ),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      identity: pulumi.decodeObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      storageTaskName: pulumi.decodeOptionalInput(
        map['storageTaskName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
