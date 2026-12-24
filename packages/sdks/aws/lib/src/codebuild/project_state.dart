// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_artifacts.dart';
import 'project_build_batch_config.dart';
import 'project_cache.dart';
import 'project_environment.dart';
import 'project_file_system_location.dart';
import 'project_logs_config.dart';
import 'project_secondary_artifact.dart';
import 'project_secondary_source.dart';
import 'project_secondary_source_version.dart';
import 'project_source.dart';
import 'project_vpc_config.dart';

/// Input properties used for looking up and filtering Project resources.
class const ProjectState({
  /// ARN of the CodeBuild project.
  final pulumi.Input<String?>? arn,

  /// Configuration block. Detailed below.
  final pulumi.Input<ProjectArtifacts?>? artifacts,

  /// Specify a maximum number of additional automatic retries after a failed build.
  /// The default is 0.
  final pulumi.Input<int?>? autoRetryLimit,

  /// Generates a publicly-accessible URL for the projects build badge. Available as
  /// `badgeUrl` attribute when enabled.
  final pulumi.Input<bool?>? badgeEnabled,

  /// URL of the build badge when `badgeEnabled` is enabled.
  final pulumi.Input<String?>? badgeUrl,

  /// Defines the batch build options for the project.
  final pulumi.Input<ProjectBuildBatchConfig?>? buildBatchConfig,

  /// Number of minutes, from 5 to 2160 (36 hours), for AWS CodeBuild to wait until timing out
  /// any related build that does not get marked as completed. The default is 60 minutes. The `buildTimeout` property is
  /// not available on the `Lambda` compute type.
  final pulumi.Input<int?>? buildTimeout,

  /// Configuration block. Detailed below.
  final pulumi.Input<ProjectCache?>? cache,

  /// Specify a maximum number of concurrent builds for the project. The value
  /// specified must be greater than 0 and less than the account concurrent running builds limit.
  final pulumi.Input<int?>? concurrentBuildLimit,

  /// Short description of the project.
  final pulumi.Input<String?>? description,

  /// KMS customer master key (CMK) to be used for encrypting
  /// the build project's build output artifacts.
  final pulumi.Input<String?>? encryptionKey,

  /// Configuration block. Detailed below.
  final pulumi.Input<ProjectEnvironment?>? environment,

  /// A set of file system locations to mount inside the build. File system locations
  /// are documented below.
  final pulumi.Input<List<ProjectFileSystemLocation>?>? fileSystemLocations,

  /// Configuration block. Detailed below.
  final pulumi.Input<ProjectLogsConfig?>? logsConfig,

  /// Project's name.
  final pulumi.Input<String?>? name,

  /// Specifies the visibility of the project's builds. Possible values are: `PUBLIC_READ`
  /// and `PRIVATE`. Default value is `PRIVATE`.
  final pulumi.Input<String?>? projectVisibility,

  /// The project identifier used with the public build APIs.
  final pulumi.Input<String?>? publicProjectAlias,

  /// Number of minutes, from 5 to 480 (8 hours), a build is allowed to be queued before it
  /// times out. The default is 8 hours. The `queuedTimeout` property is not available on the `Lambda` compute type.
  final pulumi.Input<int?>? queuedTimeout,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ARN of the IAM role that enables CodeBuild to access the CloudWatch Logs and
  /// Amazon S3 artifacts for the project's builds in order to display them publicly. Only applicable if
  /// `projectVisibility` is `PUBLIC_READ`.
  final pulumi.Input<String?>? resourceAccessRole,

  /// Configuration block. Detailed below.
  final pulumi.Input<List<ProjectSecondaryArtifact>?>? secondaryArtifacts,

  /// Configuration block. Detailed below.
  final pulumi.Input<List<ProjectSecondarySourceVersion>?>?
  secondarySourceVersions,

  /// Configuration block. Detailed below.
  final pulumi.Input<List<ProjectSecondarySource>?>? secondarySources,

  /// ARN of the AWS Identity and Access Management (IAM) role that
  /// enables AWS CodeBuild to interact with dependent AWS services on behalf of the AWS account.
  final pulumi.Input<String?>? serviceRole,

  /// Configuration block. Detailed below.
  ///
  /// The following arguments are optional:
  final pulumi.Input<ProjectSource?>? source,

  /// Version of the build input to be built for this project. If not specified, the latest
  /// version is used.
  final pulumi.Input<String?>? sourceVersion,

  /// Map of tags to assign to the resource. If configured with a provider
  /// `defaultTags` configuration block
  /// present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider
  /// `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Configuration block. Detailed below.
  final pulumi.Input<ProjectVpcConfig?>? vpcConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'artifacts':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectArtifacts,
            Map<String, dynamic>
          >(artifacts, (value) => value.toMap()),
      'autoRetryLimit': ?autoRetryLimit,
      'badgeEnabled': ?badgeEnabled,
      'badgeUrl': ?badgeUrl,
      'buildBatchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectBuildBatchConfig,
            Map<String, dynamic>
          >(buildBatchConfig, (value) => value.toMap()),
      'buildTimeout': ?buildTimeout,
      'cache':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectCache,
            Map<String, dynamic>
          >(cache, (value) => value.toMap()),
      'concurrentBuildLimit': ?concurrentBuildLimit,
      'description': ?description,
      'encryptionKey': ?encryptionKey,
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectEnvironment,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'fileSystemLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectFileSystemLocation>,
            List<Map<String, dynamic>>
          >(
            fileSystemLocations,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectFileSystemLocation,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'logsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectLogsConfig,
            Map<String, dynamic>
          >(logsConfig, (value) => value.toMap()),
      'name': ?name,
      'projectVisibility': ?projectVisibility,
      'publicProjectAlias': ?publicProjectAlias,
      'queuedTimeout': ?queuedTimeout,
      'region': ?region,
      'resourceAccessRole': ?resourceAccessRole,
      'secondaryArtifacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectSecondaryArtifact>,
            List<Map<String, dynamic>>
          >(
            secondaryArtifacts,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectSecondaryArtifact,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondarySourceVersions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectSecondarySourceVersion>,
            List<Map<String, dynamic>>
          >(
            secondarySourceVersions,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectSecondarySourceVersion,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondarySources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectSecondarySource>,
            List<Map<String, dynamic>>
          >(
            secondarySources,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectSecondarySource,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceRole': ?serviceRole,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'sourceVersion': ?sourceVersion,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectVpcConfig,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      artifacts: pulumi.decodeOptionalObjectInput(
        map['artifacts'],
        ProjectArtifacts.fromMap,
      ),
      autoRetryLimit: pulumi.decodeOptionalInput(
        map['autoRetryLimit'],
        pulumi.decodeInt,
      ),
      badgeEnabled: pulumi.decodeOptionalInput(
        map['badgeEnabled'],
        pulumi.decodeBool,
      ),
      badgeUrl: pulumi.decodeOptionalInput(
        map['badgeUrl'],
        pulumi.decodeString,
      ),
      buildBatchConfig: pulumi.decodeOptionalObjectInput(
        map['buildBatchConfig'],
        ProjectBuildBatchConfig.fromMap,
      ),
      buildTimeout: pulumi.decodeOptionalInput(
        map['buildTimeout'],
        pulumi.decodeInt,
      ),
      cache: pulumi.decodeOptionalObjectInput(
        map['cache'],
        ProjectCache.fromMap,
      ),
      concurrentBuildLimit: pulumi.decodeOptionalInput(
        map['concurrentBuildLimit'],
        pulumi.decodeInt,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionKey: pulumi.decodeOptionalInput(
        map['encryptionKey'],
        pulumi.decodeString,
      ),
      environment: pulumi.decodeOptionalObjectInput(
        map['environment'],
        ProjectEnvironment.fromMap,
      ),
      fileSystemLocations: pulumi.decodeOptionalInput(
        map['fileSystemLocations'],
        (value) =>
            pulumi.decodeObjectList(value, ProjectFileSystemLocation.fromMap),
      ),
      logsConfig: pulumi.decodeOptionalObjectInput(
        map['logsConfig'],
        ProjectLogsConfig.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectVisibility: pulumi.decodeOptionalInput(
        map['projectVisibility'],
        pulumi.decodeString,
      ),
      publicProjectAlias: pulumi.decodeOptionalInput(
        map['publicProjectAlias'],
        pulumi.decodeString,
      ),
      queuedTimeout: pulumi.decodeOptionalInput(
        map['queuedTimeout'],
        pulumi.decodeInt,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      resourceAccessRole: pulumi.decodeOptionalInput(
        map['resourceAccessRole'],
        pulumi.decodeString,
      ),
      secondaryArtifacts: pulumi.decodeOptionalInput(
        map['secondaryArtifacts'],
        (value) =>
            pulumi.decodeObjectList(value, ProjectSecondaryArtifact.fromMap),
      ),
      secondarySourceVersions: pulumi.decodeOptionalInput(
        map['secondarySourceVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          ProjectSecondarySourceVersion.fromMap,
        ),
      ),
      secondarySources: pulumi.decodeOptionalInput(
        map['secondarySources'],
        (value) =>
            pulumi.decodeObjectList(value, ProjectSecondarySource.fromMap),
      ),
      serviceRole: pulumi.decodeOptionalInput(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        ProjectSource.fromMap,
      ),
      sourceVersion: pulumi.decodeOptionalInput(
        map['sourceVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        ProjectVpcConfig.fromMap,
      ),
    );
  }
}
