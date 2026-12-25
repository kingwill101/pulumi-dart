import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getSite.
class const GetSiteResult({
  final bool? analytics,
  final String? buildCommand,
  final String? buildRuntime,
  final String? createdAt,
  final String? deploymentId,
  final bool? enabled,
  final String? framework,
  final String? id,
  final String? installCommand,
  final bool? logging,
  final String? name,
  final String? outputDirectory,
  final String? projectId,
  final int? timeout,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'analytics': ?analytics,
      'buildCommand': ?buildCommand,
      'buildRuntime': ?buildRuntime,
      'createdAt': ?createdAt,
      'deploymentId': ?deploymentId,
      'enabled': ?enabled,
      'framework': ?framework,
      'id': ?id,
      'installCommand': ?installCommand,
      'logging': ?logging,
      'name': ?name,
      'outputDirectory': ?outputDirectory,
      'projectId': ?projectId,
      'timeout': ?timeout,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      analytics: pulumi.decodeOptional(map['analytics'], pulumi.decodeBool),
      buildCommand: pulumi.decodeOptional(
        map['buildCommand'],
        pulumi.decodeString,
      ),
      buildRuntime: pulumi.decodeOptional(
        map['buildRuntime'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      deploymentId: pulumi.decodeOptional(
        map['deploymentId'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptional(map['enabled'], pulumi.decodeBool),
      framework: pulumi.decodeOptional(map['framework'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      installCommand: pulumi.decodeOptional(
        map['installCommand'],
        pulumi.decodeString,
      ),
      logging: pulumi.decodeOptional(map['logging'], pulumi.decodeBool),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputDirectory: pulumi.decodeOptional(
        map['outputDirectory'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptional(map['projectId'], pulumi.decodeString),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeInt),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
