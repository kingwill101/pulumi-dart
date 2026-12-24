// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_repository_cleanup_policy.dart';
import 'get_repository_docker_config.dart';
import 'get_repository_maven_config.dart';
import 'get_repository_platform_logs_config.dart';
import 'get_repository_remote_repository_config.dart';
import 'get_repository_virtual_repository_config.dart';
import 'get_repository_vulnerability_scanning_config.dart';

/// Result data returned by getRepository.
class const GetRepositoryResult({
  final List<GetRepositoryCleanupPolicy>? cleanupPolicies,
  final bool? cleanupPolicyDryRun,
  final String? createTime,
  final String? deletionPolicy,
  final String? description,
  final bool? disallowUnspecifiedMode,
  final List<GetRepositoryDockerConfig>? dockerConfigs,
  final Map<String, String>? effectiveLabels,
  final String? format,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? kmsKeyName,
  final Map<String, String>? labels,
  final String? location,
  final List<GetRepositoryMavenConfig>? mavenConfigs,
  final String? mode,
  final String? name,
  final List<GetRepositoryPlatformLogsConfig>? platformLogsConfigs,
  final String? project,
  final Map<String, String>? pulumiLabels,
  final String? registryUri,
  final List<GetRepositoryRemoteRepositoryConfig>? remoteRepositoryConfigs,
  final String? repositoryId,
  final String? updateTime,
  final List<GetRepositoryVirtualRepositoryConfig>? virtualRepositoryConfigs,
  final List<GetRepositoryVulnerabilityScanningConfig>?
  vulnerabilityScanningConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanupPolicies': ?switch (cleanupPolicies) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoryCleanupPolicy,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'cleanupPolicyDryRun': ?cleanupPolicyDryRun,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disallowUnspecifiedMode': ?disallowUnspecifiedMode,
      'dockerConfigs': ?switch (dockerConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoryDockerConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'effectiveLabels': ?effectiveLabels,
      'format': ?format,
      'id': ?id,
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'location': ?location,
      'mavenConfigs': ?switch (mavenConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoryMavenConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'mode': ?mode,
      'name': ?name,
      'platformLogsConfigs': ?switch (platformLogsConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoryPlatformLogsConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'registryUri': ?registryUri,
      'remoteRepositoryConfigs': ?switch (remoteRepositoryConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoryRemoteRepositoryConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'repositoryId': ?repositoryId,
      'updateTime': ?updateTime,
      'virtualRepositoryConfigs': ?switch (virtualRepositoryConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoryVirtualRepositoryConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'vulnerabilityScanningConfigs': ?switch (vulnerabilityScanningConfigs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetRepositoryVulnerabilityScanningConfig,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanupPolicies: pulumi.decodeOptional(
        map['cleanupPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, GetRepositoryCleanupPolicy.fromMap),
      ),
      cleanupPolicyDryRun: pulumi.decodeOptional(
        map['cleanupPolicyDryRun'],
        pulumi.decodeBool,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      deletionPolicy: pulumi.decodeOptional(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      disallowUnspecifiedMode: pulumi.decodeOptional(
        map['disallowUnspecifiedMode'],
        pulumi.decodeBool,
      ),
      dockerConfigs: pulumi.decodeOptional(
        map['dockerConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetRepositoryDockerConfig.fromMap),
      ),
      effectiveLabels: pulumi.decodeOptional(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      mavenConfigs: pulumi.decodeOptional(
        map['mavenConfigs'],
        (value) =>
            pulumi.decodeObjectList(value, GetRepositoryMavenConfig.fromMap),
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      platformLogsConfigs: pulumi.decodeOptional(
        map['platformLogsConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryPlatformLogsConfig.fromMap,
        ),
      ),
      project: pulumi.decodeOptional(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptional(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      registryUri: pulumi.decodeOptional(
        map['registryUri'],
        pulumi.decodeString,
      ),
      remoteRepositoryConfigs: pulumi.decodeOptional(
        map['remoteRepositoryConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryRemoteRepositoryConfig.fromMap,
        ),
      ),
      repositoryId: pulumi.decodeOptional(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      virtualRepositoryConfigs: pulumi.decodeOptional(
        map['virtualRepositoryConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryVirtualRepositoryConfig.fromMap,
        ),
      ),
      vulnerabilityScanningConfigs: pulumi.decodeOptional(
        map['vulnerabilityScanningConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetRepositoryVulnerabilityScanningConfig.fromMap,
        ),
      ),
    );
  }
}
