// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_directory_role_templates_role_template.dart';

/// Result data returned by getDirectoryRoleTemplates.
class const GetDirectoryRoleTemplatesResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The object IDs of the role templates.
  final List<String>? objectIds,

  /// A list of role templates. Each `roleTemplate` object provides the attributes documented below.
  final List<GetDirectoryRoleTemplatesRoleTemplate>? roleTemplates,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'objectIds': ?objectIds,
      'roleTemplates': ?switch (roleTemplates) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDirectoryRoleTemplatesRoleTemplate,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      objectIds: pulumi.decodeOptional(
        map['objectIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      roleTemplates: pulumi.decodeOptional(
        map['roleTemplates'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDirectoryRoleTemplatesRoleTemplate.fromMap,
        ),
      ),
    );
  }
}
