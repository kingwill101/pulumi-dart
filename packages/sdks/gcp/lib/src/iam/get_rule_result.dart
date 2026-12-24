// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRule.
class const GetRuleResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// specifies the list of one or more permissions to include in the custom role, such as - `iam.roles.get`
  final List<String>? includedPermissions,
  final String? name,

  /// indicates the stage of a role in the launch lifecycle, such as `GA`, `BETA` or `ALPHA`.
  final String? stage,

  /// is a friendly title for the role, such as "Role Viewer"
  final String? title,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'includedPermissions': ?includedPermissions,
      'name': ?name,
      'stage': ?stage,
      'title': ?title,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      includedPermissions: pulumi.decodeOptional(
        map['includedPermissions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      stage: pulumi.decodeOptional(map['stage'], pulumi.decodeString),
      title: pulumi.decodeOptional(map['title'], pulumi.decodeString),
    );
  }
}
