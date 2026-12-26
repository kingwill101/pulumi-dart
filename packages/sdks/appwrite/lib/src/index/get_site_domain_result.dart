import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSiteDomain.
class const GetSiteDomainResult({
  final String? deploymentId,
  final String? domain,
  final String? id,
  final String? previewDomain,
  final String? projectId,
  final String? siteId,
  final String? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'deploymentId': ?deploymentId,
      'domain': ?domain,
      'id': ?id,
      'previewDomain': ?previewDomain,
      'projectId': ?projectId,
      'siteId': ?siteId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      previewDomain: pulumi.decodeOptional(
        map['previewDomain'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      siteId: pulumi.decodeOptional(map['siteId'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
    );
  }
}
