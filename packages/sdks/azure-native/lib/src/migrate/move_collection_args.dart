// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'identity.dart';
import 'move_collection_properties.dart';

/// {@template pulumi_migrate_move_collection_args_doc}
/// The set of arguments for MoveCollection.
/// {@endtemplate}
/// {@macro pulumi_migrate_move_collection_args_doc}
class const MoveCollectionArgs({
  /// Defines the MSI properties of the Move Collection.
  final pulumi.Input<Identity?>? identity,

  /// The geo-location where the resource lives.
  final pulumi.Input<String?>? location,

  /// The Move Collection Name.
  final pulumi.Input<String?>? moveCollectionName,

  /// Defines the move collection properties.
  final pulumi.Input<MoveCollectionProperties?>? properties,

  /// The Resource Group Name.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'identity':
          ?pulumi.Input.mapOptionalInputValue<Identity, Map<String, dynamic>>(
            identity,
            (value) => value.toMap(),
          ),
      'location': ?location,
      'moveCollectionName': ?moveCollectionName,
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            MoveCollectionProperties,
            Map<String, dynamic>
          >(properties, (value) => value.toMap()),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        Identity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      moveCollectionName: pulumi.decodeOptionalInput(
        map['moveCollectionName'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeOptionalObjectInput(
        map['properties'],
        MoveCollectionProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
