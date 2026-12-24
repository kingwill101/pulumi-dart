// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'custom_directory_role_permission.dart';

/// Input properties used for looking up and filtering CustomDirectoryRole resources.
class const CustomDirectoryRoleState({
  /// The description of the custom directory role.
  final pulumi.Input<String?>? description,

  /// The display name of the custom directory role.
  final pulumi.Input<String?>? displayName,

  /// Indicates whether the role is enabled for assignment.
  final pulumi.Input<bool?>? enabled,

  /// The object ID of the custom directory role.
  final pulumi.Input<String?>? objectId,

  /// A collection of `permissions` blocks as documented below.
  final pulumi.Input<List<CustomDirectoryRolePermission>?>? permissions,

  /// Custom template identifier that is typically used if one needs an identifier to be the same across different directories. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? templateId,

  /// The version of the role definition. This can be any arbitrary string between 1-128 characters.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': ?displayName,
      'enabled': ?enabled,
      'objectId': ?objectId,
      'permissions':
          ?pulumi.Input.mapOptionalInputValue<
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
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      objectId: pulumi.decodeOptionalInput(
        map['objectId'],
        pulumi.decodeString,
      ),
      permissions: pulumi.decodeOptionalInput(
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
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
