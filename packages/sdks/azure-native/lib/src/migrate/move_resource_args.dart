// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'move_resource_properties.dart';

/// {@template pulumi_migrate_move_resource_args_doc}
/// The set of arguments for MoveResource.
/// {@endtemplate}
/// {@macro pulumi_migrate_move_resource_args_doc}
class const MoveResourceArgs({
  /// The Move Collection Name.
  required final pulumi.Input<String> moveCollectionName,

  /// The Move Resource Name.
  final pulumi.Input<String?>? moveResourceName,

  /// Defines the move resource properties.
  final pulumi.Input<MoveResourceProperties?>? properties,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'moveCollectionName': moveCollectionName,
      'moveResourceName': ?moveResourceName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            MoveResourceProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      moveCollectionName: pulumi.decodeInput(
        map['moveCollectionName'],
        pulumi.decodeString,
      ),
      moveResourceName: pulumi.decodeOptionalInput(
        map['moveResourceName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        MoveResourceProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
