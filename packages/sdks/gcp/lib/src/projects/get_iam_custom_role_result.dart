// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getIamCustomRole.
class const GetIamCustomRoleResult({
  final bool? deleted,
  final String? deletionPolicy,
  final String? description,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,
  final List<String>? permissions,
  final String? project,
  final String? roleId,
  final String? stage,
  final String? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deleted': ?deleted,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'id': ?id,
      'name': ?name,
      'permissions': ?permissions,
      'project': ?project,
      'roleId': ?roleId,
      'stage': ?stage,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deleted: pulumi.decodeOptional(map['deleted'], pulumi.decodeBool),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      permissions: pulumi.decodeOptional(
        map['permissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      roleId: pulumi.decodeOptional(map['roleId'], pulumi.decodeString),
      stage: pulumi.decodeOptional(map['stage'], pulumi.decodeString),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
    );
  }
}
