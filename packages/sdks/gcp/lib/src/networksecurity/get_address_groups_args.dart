// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_networksecurity_get_address_groups_get_address_groups_args_doc}
/// Arguments for getAddressGroups.
/// {@endtemplate}
/// {@macro pulumi_networksecurity_get_address_groups_get_address_groups_args_doc}
class const GetAddressGroupsArgs({
  /// The location of the Address Group.
  ///
  /// - - -
  required final pulumi.Input<String> location,

  /// The parent of the Address Group. Use `organizations/{organization_id}` for organization-level address groups or `projects/{project_id}` for project-level address groups. Conflicts with `project`.
  ///
  /// &gt; **Note:** Exactly one of `project` or `parent` should be specified. If neither is set, the project is inferred from the provider configuration.
  final pulumi.Input<String?>? parent,

  /// The ID of the project. Conflicts with `parent`.
  final pulumi.Input<String?>? project,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'parent': ?parent,
      'project': ?project,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      parent: pulumi.decodeOptionalInput(map['parent'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
    );
  }
}
