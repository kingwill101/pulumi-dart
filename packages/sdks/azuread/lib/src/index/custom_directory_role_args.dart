// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_directory_role_permission.dart';

/// {@template pulumi_index_custom_directory_role_custom_directory_role_args_doc}
/// The set of arguments for CustomDirectoryRole.
/// {@endtemplate}
/// {@macro pulumi_index_custom_directory_role_custom_directory_role_args_doc}
class const CustomDirectoryRoleArgs({
  /// The description of the custom directory role.
  final pulumi.Input<String?>? description,

  /// The display name of the custom directory role.
  required final pulumi.Input<String> displayName,

  /// Indicates whether the role is enabled for assignment.
  required final pulumi.Input<bool> enabled,

  /// A collection of `permissions` blocks as documented below.
  required final pulumi.Input<List<CustomDirectoryRolePermission>> permissions,

  /// Custom template identifier that is typically used if one needs an identifier to be the same across different directories. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? templateId,

  /// The version of the role definition. This can be any arbitrary string between 1-128 characters.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'enabled': enabled,
      'permissions':
          pulumi.Input.mapInputValue<
            List<CustomDirectoryRolePermission>,
            List<Map<String, dynamic>>
          >(
            permissions,
            (value) =>
                pulumi.Input.encodeList<
                  CustomDirectoryRolePermission,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'templateId': ?templateId,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeObjectList(
          value,
          CustomDirectoryRolePermission.fromMap,
        ),
      ),
      templateId: pulumi.decodeOptionalInput(
        map['templateId'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
