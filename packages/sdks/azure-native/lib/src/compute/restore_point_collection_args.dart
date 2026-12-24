// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'restore_point_collection_source_properties.dart';

/// {@template pulumi_compute_restore_point_collection_args_doc}
/// The set of arguments for RestorePointCollection.
/// {@endtemplate}
/// {@macro pulumi_compute_restore_point_collection_args_doc}
class const RestorePointCollectionArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// The name of the restore point collection.
  final pulumi.Input<String?>? restorePointCollectionName,

  /// The properties of the source resource that this restore point collection is created from.
  final pulumi.Input<RestorePointCollectionSourceProperties?>? source,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'restorePointCollectionName': ?restorePointCollectionName,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            RestorePointCollectionSourceProperties,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      restorePointCollectionName: pulumi.decodeOptionalInput(
        map['restorePointCollectionName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        RestorePointCollectionSourceProperties.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
