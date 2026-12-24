// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'group_properties.dart';

/// {@template pulumi_migrate_group_args_doc}
/// The set of arguments for Group.
/// {@endtemplate}
/// {@macro pulumi_migrate_group_args_doc}
class const GroupArgs({
  /// For optimistic concurrency control.
  final pulumi.Input<String?>? eTag,

  /// Unique name of a group within a project.
  final pulumi.Input<String?>? groupName,

  /// Name of the Azure Migrate project.
  required final pulumi.Input<String> projectName,

  /// Properties of the group.
  required final pulumi.Input<GroupProperties> properties,

  /// Name of the Azure Resource Group that project is part of.
  required final pulumi.Input<String> resourceGroupName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'eTag': ?eTag,
      'groupName': ?groupName,
      'projectName': projectName,
      'properties':
          pulumi.Input.mapInputValue<GroupProperties, Map<String, dynamic>>(
            properties,
            (value) => value.toMap(),
          ),
      'resourceGroupName': resourceGroupName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      eTag: pulumi.decodeOptionalInput(map['eTag'], pulumi.decodeString),
      groupName: pulumi.decodeOptionalInput(
        map['groupName'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeInput(map['projectName'], pulumi.decodeString),
      properties: pulumi.decodeObjectInput(
        map['properties'],
        GroupProperties.fromMap,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
    );
  }
}
