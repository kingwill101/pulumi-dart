import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDocumentsdb.
class const GetDocumentsdbResult({
  final String? createdAt,
  final bool? enabled,
  final String? engine,
  final String? id,
  final String? name,
  final String? projectId,
  final int? replicas,
  final String? specification,
  final String? status,
  final String? type,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': ?createdAt,
      'enabled': ?enabled,
      'engine': ?engine,
      'id': ?id,
      'name': ?name,
      'projectId': ?projectId,
      'replicas': ?replicas,
      'specification': ?specification,
      'status': ?status,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      engine: pulumi.decodeOptional(map['engine'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      replicas: pulumi.decodeOptional(map['replicas'], pulumi.decodeInt),
      specification: pulumi.decodeOptional(
        map['specification'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
