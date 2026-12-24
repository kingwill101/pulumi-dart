// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'creator_properties.dart';

/// {@template pulumi_maps_creator_args_doc}
/// The set of arguments for Creator.
/// {@endtemplate}
/// {@macro pulumi_maps_creator_args_doc}
class const CreatorArgs({
  /// The name of the Maps Account.
  required final pulumi.Input<String> accountName,

  /// The name of the Maps Creator instance.
  final pulumi.Input<String?>? creatorName,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The Creator resource properties.
  required final pulumi.Input<CreatorProperties> properties,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountName': accountName,
      'creatorName': ?creatorName,
      'location': ?location,
      'properties':
          pulumi.Input.mapInputValue<CreatorProperties, Map<String, dynamic>>(
            properties,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountName: pulumi.decodeInput(map['accountName'], pulumi.decodeString),
      creatorName: pulumi.decodeOptionalInput(
        map['creatorName'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        CreatorProperties.fromMap,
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
