// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetIamCustomRolesRole({
  /// The current deleted state of the role.
  required final pulumi.Input<bool> deleted,

  /// A human-readable description for the role.
  required final pulumi.Input<String> description,

  /// an identifier for the resource with the format `organizations/{{org_id}}/roles/{{role_id}}`.
  required final pulumi.Input<String> id,

  /// The name of the role in the format `organizations/{{org_id}}/roles/{{role_id}}`. Like `id`, this field can be used as a reference in other resources such as IAM role bindings.
  required final pulumi.Input<String> name,

  /// The names of the permissions this role grants when bound in an IAM policy.
  required final pulumi.Input<List<String>> permissions,

  /// The camel case role id used for this role.
  required final pulumi.Input<String> roleId,

  /// The current launch stage of the role. List of possible stages is [here](https://cloud.google.com/iam/reference/rest/v1/organizations.roles#Role.RoleLaunchStage).
  required final pulumi.Input<String> stage,

  /// A human-readable title for the role.
  required final pulumi.Input<String> title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleted': deleted,
      'description': description,
      'id': id,
      'name': name,
      'permissions': permissions,
      'roleId': roleId,
      'stage': stage,
      'title': title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleted: pulumi.decodeInput(map['deleted'], pulumi.decodeBool),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeInput(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleId: pulumi.decodeInput(map['roleId'], pulumi.decodeString),
      stage: pulumi.decodeInput(map['stage'], pulumi.decodeString),
      title: pulumi.decodeInput(map['title'], pulumi.decodeString),
    );
  }
}
