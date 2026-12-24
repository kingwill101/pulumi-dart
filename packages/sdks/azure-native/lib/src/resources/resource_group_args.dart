// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_resources_resource_group_args_doc}
/// The set of arguments for ResourceGroup.
/// {@endtemplate}
/// {@macro pulumi_resources_resource_group_args_doc}
class const ResourceGroupArgs({
  /// The location of the resource group. It cannot be changed after the resource group has been created. It must be one of the supported Azure locations.
  final pulumi.Input<String?>? location,

  /// The ID of the resource that manages this resource group.
  final pulumi.Input<String?>? managedBy,

  /// The name of the resource group to create or update. Can include alphanumeric, underscore, parentheses, hyphen, period (except at end), and Unicode characters that match the allowed characters.
  final pulumi.Input<String?>? resourceGroupName,

  /// The tags attached to the resource group.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'managedBy': ?managedBy,
      'resourceGroupName': ?resourceGroupName,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      managedBy: pulumi.decodeOptionalInput(
        map['managedBy'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptionalInput(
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
