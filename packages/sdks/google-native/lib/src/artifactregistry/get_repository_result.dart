// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'docker_repository_config_response.dart';
import 'maven_repository_config_response.dart';
import 'remote_repository_config_response.dart';
import 'virtual_repository_config_response.dart';

/// Result data returned by getRepository.
class const GetRepositoryResult({
  /// Optional. Cleanup policies for this repository. Cleanup policies indicate when certain package versions can be automatically deleted. Map keys are policy IDs supplied by users during policy creation. They must unique within a repository and be under 128 characters in length.
  final Map<String, String>? cleanupPolicies,

  /// Optional. If true, the cleanup pipeline is prevented from deleting versions in this repository.
  final bool? cleanupPolicyDryRun,

  /// The time when the repository was created.
  final String? createTime,

  /// The user-provided description of the repository.
  final String? description,

  /// Docker repository config contains repository level configuration for the repositories of docker type.
  final DockerRepositoryConfigResponse? dockerConfig,

  /// Optional. The format of packages that are stored in the repository.
  final String? format,

  /// The Cloud KMS resource name of the customer managed encryption key that's used to encrypt the contents of the Repository. Has the form: `projects/my-project/locations/my-region/keyRings/my-kr/cryptoKeys/my-key`. This value may not be changed after the Repository has been created.
  final String? kmsKeyName,

  /// Labels with user-defined metadata. This field may contain up to 64 entries. Label keys and values may be no longer than 63 characters. Label keys must begin with a lowercase letter and may only contain lowercase letters, numeric characters, underscores, and dashes.
  final Map<String, String>? labels,

  /// Maven repository config contains repository level configuration for the repositories of maven type.
  final MavenRepositoryConfigResponse? mavenConfig,

  /// Optional. The mode of the repository.
  final String? mode,

  /// The name of the repository, for example: `projects/p1/locations/us-central1/repositories/repo1`.
  final String? name,

  /// Configuration specific for a Remote Repository.
  final RemoteRepositoryConfigResponse? remoteRepositoryConfig,

  /// If set, the repository satisfies physical zone separation.
  final bool? satisfiesPzs,

  /// The size, in bytes, of all artifact storage in this repository. Repositories that are generally available or in public preview use this to calculate storage costs.
  final String? sizeBytes,

  /// The time when the repository was last updated.
  final String? updateTime,

  /// Configuration specific for a Virtual Repository.
  final VirtualRepositoryConfigResponse? virtualRepositoryConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanupPolicies': ?cleanupPolicies,
      'cleanupPolicyDryRun': ?cleanupPolicyDryRun,
      'createTime': ?createTime,
      'description': ?description,
      'dockerConfig': ?dockerConfig?.toMap(),
      'format': ?format,
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'mavenConfig': ?mavenConfig?.toMap(),
      'mode': ?mode,
      'name': ?name,
      'remoteRepositoryConfig': ?remoteRepositoryConfig?.toMap(),
      'satisfiesPzs': ?satisfiesPzs,
      'sizeBytes': ?sizeBytes,
      'updateTime': ?updateTime,
      'virtualRepositoryConfig': ?virtualRepositoryConfig?.toMap(),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanupPolicies: pulumi.decodeOptional(
        map['cleanupPolicies'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      cleanupPolicyDryRun: pulumi.decodeOptional(
        map['cleanupPolicyDryRun'],
        pulumi.decodeBool,
      ),
      createTime: pulumi.decodeOptional(map['createTime'], pulumi.decodeString),
      description: pulumi.decodeOptional(
        map['description'],
        pulumi.decodeString,
      ),
      dockerConfig: pulumi.decodeNullableObject(
        map['dockerConfig'],
        DockerRepositoryConfigResponse.fromMap,
      ),
      format: pulumi.decodeOptional(map['format'], pulumi.decodeString),
      kmsKeyName: pulumi.decodeOptional(map['kmsKeyName'], pulumi.decodeString),
      labels: pulumi.decodeOptional(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      mavenConfig: pulumi.decodeNullableObject(
        map['mavenConfig'],
        MavenRepositoryConfigResponse.fromMap,
      ),
      mode: pulumi.decodeOptional(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      remoteRepositoryConfig: pulumi.decodeNullableObject(
        map['remoteRepositoryConfig'],
        RemoteRepositoryConfigResponse.fromMap,
      ),
      satisfiesPzs: pulumi.decodeOptional(
        map['satisfiesPzs'],
        pulumi.decodeBool,
      ),
      sizeBytes: pulumi.decodeOptional(map['sizeBytes'], pulumi.decodeString),
      updateTime: pulumi.decodeOptional(map['updateTime'], pulumi.decodeString),
      virtualRepositoryConfig: pulumi.decodeNullableObject(
        map['virtualRepositoryConfig'],
        VirtualRepositoryConfigResponse.fromMap,
      ),
    );
  }
}
