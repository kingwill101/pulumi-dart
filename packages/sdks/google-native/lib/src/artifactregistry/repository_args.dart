// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'docker_repository_config.dart';
import 'maven_repository_config.dart';
import 'remote_repository_config.dart';
import 'repository_format.dart';
import 'repository_mode.dart';
import 'virtual_repository_config.dart';

/// {@template pulumi_artifactregistry_v1_repository_args_doc}
/// The set of arguments for Repository.
/// {@endtemplate}
/// {@macro pulumi_artifactregistry_v1_repository_args_doc}
class const RepositoryArgs({
  /// Optional. Cleanup policies for this repository. Cleanup policies indicate when certain package versions can be automatically deleted. Map keys are policy IDs supplied by users during policy creation. They must unique within a repository and be under 128 characters in length.
  final pulumi.Input<Map<String, String>?>? cleanupPolicies,

  /// Optional. If true, the cleanup pipeline is prevented from deleting versions in this repository.
  final pulumi.Input<bool?>? cleanupPolicyDryRun,

  /// The user-provided description of the repository.
  final pulumi.Input<String?>? description,

  /// Docker repository config contains repository level configuration for the repositories of docker type.
  final pulumi.Input<DockerRepositoryConfig?>? dockerConfig,

  /// Optional. The format of packages that are stored in the repository.
  final pulumi.Input<RepositoryFormat?>? format,

  /// The Cloud KMS resource name of the customer managed encryption key that's used to encrypt the contents of the Repository. Has the form: `projects/my-project/locations/my-region/keyRings/my-kr/cryptoKeys/my-key`. This value may not be changed after the Repository has been created.
  final pulumi.Input<String?>? kmsKeyName,

  /// Labels with user-defined metadata. This field may contain up to 64 entries. Label keys and values may be no longer than 63 characters. Label keys must begin with a lowercase letter and may only contain lowercase letters, numeric characters, underscores, and dashes.
  final pulumi.Input<Map<String, String>?>? labels,
  final pulumi.Input<String?>? location,

  /// Maven repository config contains repository level configuration for the repositories of maven type.
  final pulumi.Input<MavenRepositoryConfig?>? mavenConfig,

  /// Optional. The mode of the repository.
  final pulumi.Input<RepositoryMode?>? mode,

  /// The name of the repository, for example: `projects/p1/locations/us-central1/repositories/repo1`.
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? project,

  /// Configuration specific for a Remote Repository.
  final pulumi.Input<RemoteRepositoryConfig?>? remoteRepositoryConfig,

  /// Required. The repository id to use for this repository.
  required final pulumi.Input<String> repositoryId,

  /// Configuration specific for a Virtual Repository.
  final pulumi.Input<VirtualRepositoryConfig?>? virtualRepositoryConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanupPolicies': ?cleanupPolicies,
      'cleanupPolicyDryRun': ?cleanupPolicyDryRun,
      'description': ?description,
      'dockerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            DockerRepositoryConfig,
            Map<String, dynamic>
          >(dockerConfig, (value) => value.toMap()),
      'format': ?pulumi.Input.mapOptionalInputValue<RepositoryFormat, String>(
        format,
        (value) => value.wireValue,
      ),
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'location': ?location,
      'mavenConfig':
          ?pulumi.Input.mapOptionalInputValue<
            MavenRepositoryConfig,
            Map<String, dynamic>
          >(mavenConfig, (value) => value.toMap()),
      'mode': ?pulumi.Input.mapOptionalInputValue<RepositoryMode, String>(
        mode,
        (value) => value.wireValue,
      ),
      'name': ?name,
      'project': ?project,
      'remoteRepositoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RemoteRepositoryConfig,
            Map<String, dynamic>
          >(remoteRepositoryConfig, (value) => value.toMap()),
      'repositoryId': repositoryId,
      'virtualRepositoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualRepositoryConfig,
            Map<String, dynamic>
          >(virtualRepositoryConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanupPolicies: pulumi.decodeOptionalInput(
        map['cleanupPolicies'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      cleanupPolicyDryRun: pulumi.decodeOptionalInput(
        map['cleanupPolicyDryRun'],
        pulumi.decodeBool,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      dockerConfig: pulumi.decodeOptionalObjectInput(
        map['dockerConfig'],
        DockerRepositoryConfig.fromMap,
      ),
      format: pulumi.decodeEnumOptionalInput(
        map['format'],
        RepositoryFormat.fromValue,
      ),
      kmsKeyName: pulumi.decodeOptionalInput(
        map['kmsKeyName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      mavenConfig: pulumi.decodeOptionalObjectInput(
        map['mavenConfig'],
        MavenRepositoryConfig.fromMap,
      ),
      mode: pulumi.decodeEnumOptionalInput(
        map['mode'],
        RepositoryMode.fromValue,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      remoteRepositoryConfig: pulumi.decodeOptionalObjectInput(
        map['remoteRepositoryConfig'],
        RemoteRepositoryConfig.fromMap,
      ),
      repositoryId: pulumi.decodeInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      virtualRepositoryConfig: pulumi.decodeOptionalObjectInput(
        map['virtualRepositoryConfig'],
        VirtualRepositoryConfig.fromMap,
      ),
    );
  }
}
