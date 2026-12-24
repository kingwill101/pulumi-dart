// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_migrate_get_move_collection_args_doc}
/// Arguments for getMoveCollection.
/// {@endtemplate}
/// {@macro pulumi_migrate_get_move_collection_args_doc}
class const GetMoveCollectionArgs({
  /// The Move Collection Name.
  required final pulumi.Input<String> moveCollectionName,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'moveCollectionName': moveCollectionName,
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      moveCollectionName: pulumi.decodeInput(
        map['moveCollectionName'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
