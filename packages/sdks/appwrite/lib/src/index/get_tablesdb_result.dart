import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getTablesdb.
class const GetTablesdbResult({
  final String? createdAt,
  final bool? enabled,
  final String? id,
  final String? name,
  final String? projectId,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'id': ?id,
      'name': ?name,
      'projectId': ?projectId,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
