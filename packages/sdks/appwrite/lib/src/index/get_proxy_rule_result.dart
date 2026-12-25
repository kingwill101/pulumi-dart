import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getProxyRule.
class const GetProxyRuleResult({
  final String? branch,
  final String? createdAt,
  final String? domain,
  final String? id,
  final String? logs,
  final String? projectId,
  final String? redirectResourceType,
  final int? redirectStatusCode,
  final String? redirectUrl,
  final String? renewAt,
  final String? resourceId,
  final String? status,
  final String? type,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branch': ?branch,
      'createdAt': ?createdAt,
      'domain': ?domain,
      'id': ?id,
      'logs': ?logs,
      'projectId': ?projectId,
      'redirectResourceType': ?redirectResourceType,
      'redirectStatusCode': ?redirectStatusCode,
      'redirectUrl': ?redirectUrl,
      'renewAt': ?renewAt,
      'resourceId': ?resourceId,
      'status': ?status,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branch: pulumi.decodeOptional(map['branch'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      logs: pulumi.decodeOptional(map['logs'], pulumi.decodeString),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      redirectResourceType: pulumi.decodeOptional(
        map['redirectResourceType'],
        pulumi.decodeString,
      ),
      redirectStatusCode: pulumi.decodeOptional(
        map['redirectStatusCode'],
        pulumi.decodeInt,
      ),
      redirectUrl: pulumi.decodeOptional(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      renewAt: pulumi.decodeOptional(map['renewAt'], pulumi.decodeString),
      resourceId: pulumi.decodeOptional(map['resourceId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
