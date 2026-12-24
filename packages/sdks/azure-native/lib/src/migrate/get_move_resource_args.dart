// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_move_resource_args_doc}
/// Arguments for getMoveResource.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_move_resource_args_doc}
class const GetMoveResourceArgs({
  /// The Move Collection Name.
  required final pulumi.Input<String> moveCollectionName,

  /// The Move Resource Name.
  required final pulumi.Input<String> moveResourceName,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'moveCollectionName': moveCollectionName,
      'moveResourceName': moveResourceName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      moveCollectionName: pulumi.decodeInput(
        map['moveCollectionName'],
        pulumi.decodeString,
      ),
      moveResourceName: pulumi.decodeInput(
        map['moveResourceName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
