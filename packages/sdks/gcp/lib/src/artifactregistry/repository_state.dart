// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'repository_cleanup_policy.dart';
import 'repository_docker_config.dart';
import 'repository_maven_config.dart';
import 'repository_platform_logs_config.dart';
import 'repository_remote_repository_config.dart';
import 'repository_virtual_repository_config.dart';
import 'repository_vulnerability_scanning_config.dart';

/// Input properties used for looking up and filtering Repository resources.
class const RepositoryState({
  /// Cleanup policies for this repository. Cleanup policies indicate when
  /// certain package versions can be automatically deleted.
  /// Map keys are policy IDs supplied by users during policy creation. They must
  /// unique within a repository and be under 128 characters in length.
  /// Structure is documented below.
  final pulumi.Input<List<RepositoryCleanupPolicy>?>? cleanupPolicies,

  /// If true, the cleanup pipeline is prevented from deleting versions in this
  /// repository.
  final pulumi.Input<bool?>? cleanupPolicyDryRun,

  /// The time when the repository was created.
  final pulumi.Input<String?>? createTime,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The user-provided description of the repository.
  final pulumi.Input<String?>? description,

  /// If this is true, an unspecified repo type will be treated as error rather
  /// than defaulting to standard.
  final pulumi.Input<bool?>? disallowUnspecifiedMode,

  /// Docker repository config contains repository level configuration for the repositories of docker type.
  /// Structure is documented below.
  final pulumi.Input<RepositoryDockerConfig?>? dockerConfig,

  /// All of labels (key/value pairs) present on the resource in GCP, including the labels configured through Pulumi, other clients and services.
  final pulumi.Input<Map<String, String>?>? effectiveLabels,

  /// The format of packages that are stored in the repository. Supported formats
  /// can be found [here](https://cloud.google.com/artifact-registry/docs/supported-formats).
  /// You can only create alpha formats if you are a member of the
  /// [alpha user group](https://cloud.google.com/artifact-registry/docs/supported-formats#alpha-access).
  final pulumi.Input<String?>? format,

  /// The Cloud KMS resource name of the customer managed encryption key that’s
  /// used to encrypt the contents of the Repository. Has the form:
  /// `projects/my-project/locations/my-region/keyRings/my-kr/cryptoKeys/my-key`.
  /// This value may not be changed after the Repository has been created.
  final pulumi.Input<String?>? kmsKeyName,

  /// Labels with user-defined metadata.
  /// This field may contain up to 64 entries. Label keys and values may be no
  /// longer than 63 characters. Label keys must begin with a lowercase letter
  /// and may only contain lowercase letters, numeric characters, underscores,
  /// and dashes.
  ///
  /// **Note**: This field is non-authoritative, and will only manage the labels present in your configuration.
  /// Please refer to the field `effectiveLabels` for all of the labels present on the resource.
  final pulumi.Input<Map<String, String>?>? labels,

  /// The name of the repository's location. In addition to specific regions,
  /// special values for multi-region locations are `asia`, `europe`, and `us`.
  /// See [here](https://cloud.google.com/artifact-registry/docs/repositories/repo-locations),
  /// or use the
  /// gcp.artifactregistry.getLocations
  /// data source for possible values.
  final pulumi.Input<String?>? location,

  /// MavenRepositoryConfig is maven related repository details.
  /// Provides additional configuration details for repositories of the maven
  /// format type.
  /// Structure is documented below.
  final pulumi.Input<RepositoryMavenConfig?>? mavenConfig,

  /// The mode configures the repository to serve artifacts from different sources.
  /// Default value is `STANDARD_REPOSITORY`.
  /// Possible values are: `STANDARD_REPOSITORY`, `VIRTUAL_REPOSITORY`, `REMOTE_REPOSITORY`.
  final pulumi.Input<String?>? mode,

  /// The name of the repository, for example:
  /// "repo1"
  final pulumi.Input<String?>? name,

  /// Configuration for platform logs.
  /// Structure is documented below.
  final pulumi.Input<RepositoryPlatformLogsConfig?>? platformLogsConfig,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The combination of labels configured directly on the resource
  /// and default labels configured on the provider.
  final pulumi.Input<Map<String, String>?>? pulumiLabels,

  /// The repository endpoint, for example: us-docker.pkg.dev/my-proj/my-repo.
  final pulumi.Input<String?>? registryUri,

  /// Configuration specific for a Remote Repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryRemoteRepositoryConfig?>? remoteRepositoryConfig,

  /// The last part of the repository name, for example:
  /// "repo1"
  final pulumi.Input<String?>? repositoryId,

  /// The time when the repository was last updated.
  final pulumi.Input<String?>? updateTime,

  /// Configuration specific for a Virtual Repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryVirtualRepositoryConfig?>?
  virtualRepositoryConfig,

  /// Configuration for vulnerability scanning of artifacts stored in this repository.
  /// Structure is documented below.
  final pulumi.Input<RepositoryVulnerabilityScanningConfig?>?
  vulnerabilityScanningConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanupPolicies':
          ?pulumi.Input.mapOptionalInputValue<
            List<RepositoryCleanupPolicy>,
            List<Map<String, dynamic>>
          >(
            cleanupPolicies,
            (value) =>
                pulumi.Input.encodeList<
                  RepositoryCleanupPolicy,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'cleanupPolicyDryRun': ?cleanupPolicyDryRun,
      'createTime': ?createTime,
      'deletionPolicy': ?deletionPolicy,
      'description': ?description,
      'disallowUnspecifiedMode': ?disallowUnspecifiedMode,
      'dockerConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryDockerConfig,
            Map<String, dynamic>
          >(dockerConfig, (value) => value.toMap()),
      'effectiveLabels': ?effectiveLabels,
      'format': ?format,
      'kmsKeyName': ?kmsKeyName,
      'labels': ?labels,
      'location': ?location,
      'mavenConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryMavenConfig,
            Map<String, dynamic>
          >(mavenConfig, (value) => value.toMap()),
      'mode': ?mode,
      'name': ?name,
      'platformLogsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryPlatformLogsConfig,
            Map<String, dynamic>
          >(platformLogsConfig, (value) => value.toMap()),
      'project': ?project,
      'pulumiLabels': ?pulumiLabels,
      'registryUri': ?registryUri,
      'remoteRepositoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryRemoteRepositoryConfig,
            Map<String, dynamic>
          >(remoteRepositoryConfig, (value) => value.toMap()),
      'repositoryId': ?repositoryId,
      'updateTime': ?updateTime,
      'virtualRepositoryConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryVirtualRepositoryConfig,
            Map<String, dynamic>
          >(virtualRepositoryConfig, (value) => value.toMap()),
      'vulnerabilityScanningConfig':
          ?pulumi.Input.mapOptionalInputValue<
            RepositoryVulnerabilityScanningConfig,
            Map<String, dynamic>
          >(vulnerabilityScanningConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanupPolicies: pulumi.decodeOptionalInput(
        map['cleanupPolicies'],
        (value) =>
            pulumi.decodeObjectList(value, RepositoryCleanupPolicy.fromMap),
      ),
      cleanupPolicyDryRun: pulumi.decodeOptionalInput(
        map['cleanupPolicyDryRun'],
        pulumi.decodeBool,
      ),
      createTime: pulumi.decodeOptionalInput(
        map['createTime'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      disallowUnspecifiedMode: pulumi.decodeOptionalInput(
        map['disallowUnspecifiedMode'],
        pulumi.decodeBool,
      ),
      dockerConfig: pulumi.decodeOptionalObjectInput(
        map['dockerConfig'],
        RepositoryDockerConfig.fromMap,
      ),
      effectiveLabels: pulumi.decodeOptionalInput(
        map['effectiveLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      format: pulumi.decodeOptionalInput(map['format'], pulumi.decodeString),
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
        RepositoryMavenConfig.fromMap,
      ),
      mode: pulumi.decodeOptionalInput(map['mode'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      platformLogsConfig: pulumi.decodeOptionalObjectInput(
        map['platformLogsConfig'],
        RepositoryPlatformLogsConfig.fromMap,
      ),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      pulumiLabels: pulumi.decodeOptionalInput(
        map['pulumiLabels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      registryUri: pulumi.decodeOptionalInput(
        map['registryUri'],
        pulumi.decodeString,
      ),
      remoteRepositoryConfig: pulumi.decodeOptionalObjectInput(
        map['remoteRepositoryConfig'],
        RepositoryRemoteRepositoryConfig.fromMap,
      ),
      repositoryId: pulumi.decodeOptionalInput(
        map['repositoryId'],
        pulumi.decodeString,
      ),
      updateTime: pulumi.decodeOptionalInput(
        map['updateTime'],
        pulumi.decodeString,
      ),
      virtualRepositoryConfig: pulumi.decodeOptionalObjectInput(
        map['virtualRepositoryConfig'],
        RepositoryVirtualRepositoryConfig.fromMap,
      ),
      vulnerabilityScanningConfig: pulumi.decodeOptionalObjectInput(
        map['vulnerabilityScanningConfig'],
        RepositoryVulnerabilityScanningConfig.fromMap,
      ),
    );
  }
}
