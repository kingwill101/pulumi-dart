// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_authorization_get_role_definition_get_role_definition_args_doc}
/// Arguments for getRoleDefinition.
/// {@endtemplate}
/// {@macro pulumi_authorization_get_role_definition_get_role_definition_args_doc}
class const GetRoleDefinitionArgs({
  /// Specifies the Name of either a built-in or custom Role Definition.
  ///
  /// &gt; **Note:** You can also use this for built-in roles such as `Contributor`, `Owner`, `Reader` and `Virtual Machine Contributor`
  final pulumi.Input<String?>? name,

  /// Specifies the ID of the Role Definition as a UUID/GUID.
  final pulumi.Input<String?>? roleDefinitionId,

  /// Specifies the Scope at which the Custom Role Definition exists.
  ///
  /// &gt; **Note:** One of `name` or `roleDefinitionId` must be specified.
  final pulumi.Input<String?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'name': ?name,
      'roleDefinitionId': ?roleDefinitionId,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      roleDefinitionId: pulumi.decodeOptionalInput(
        map['roleDefinitionId'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
    );
  }
}
