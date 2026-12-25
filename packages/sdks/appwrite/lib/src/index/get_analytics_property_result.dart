import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAnalyticsProperty.
class const GetAnalyticsPropertyResult({
  final List<String>? allowedOrigins,
  final String? createdAt,
  final String? domain,
  final bool? enabled,
  final String? id,
  final bool? identifyUsers,
  final String? name,
  final String? projectId,
  final String? type,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowedOrigins': ?allowedOrigins,
      'createdAt': ?createdAt,
      'domain': ?domain,
      'enabled': ?enabled,
      'id': ?id,
      'identifyUsers': ?identifyUsers,
      'name': ?name,
      'projectId': ?projectId,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowedOrigins: pulumi.decodeOptional(
        map['allowedOrigins'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identifyUsers: pulumi.decodeOptional(
        map['identifyUsers'],
        pulumi.decodeBool,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
