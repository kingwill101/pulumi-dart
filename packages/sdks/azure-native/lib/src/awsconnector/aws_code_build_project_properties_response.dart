// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'logs_config_response.dart';
import 'project_artifacts_response.dart';
import 'project_badge_response.dart';
import 'project_build_batch_config_response.dart';
import 'project_cache_response.dart';
import 'project_environment_response.dart';
import 'project_file_system_location_response.dart';
import 'project_source_response.dart';
import 'project_source_version_response.dart';
import 'project_visibility_type_enum_value_response.dart';
import 'tag_response.dart';
import 'vpc_config_response.dart';
import 'webhook_response.dart';

/// Definition of awsCodeBuildProject
class const AwsCodeBuildProjectPropertiesResponse({
  /// &lt;p&gt;The Amazon Resource Name (ARN) of the build project.&lt;/p&gt;
  final pulumi.Input<String?>? arn,

  /// &lt;p&gt;Information about the build output artifacts for the build project.&lt;/p&gt;
  final pulumi.Input<ProjectArtifactsResponse?>? artifacts,

  /// &lt;p&gt;Information about the build badge for the build project.&lt;/p&gt;
  final pulumi.Input<ProjectBadgeResponse?>? badge,

  /// &lt;p&gt;A &lt;a&gt;ProjectBuildBatchConfig&lt;/a&gt; object that defines the batch build options for the project.&lt;/p&gt;
  final pulumi.Input<ProjectBuildBatchConfigResponse?>? buildBatchConfig,

  /// &lt;p&gt;Information about the cache for the build project.&lt;/p&gt;
  final pulumi.Input<ProjectCacheResponse?>? cache,

  /// &lt;p&gt;The maximum number of concurrent builds that are allowed for this project.&lt;/p&gt; &lt;p&gt;New builds are only started if the current number of builds is less than or equal to this limit. If the current build count meets this limit, new builds are throttled and are not run.&lt;/p&gt;
  final pulumi.Input<int?>? concurrentBuildLimit,

  /// &lt;p&gt;When the build project was created, expressed in Unix time format.&lt;/p&gt;
  final pulumi.Input<String?>? created,

  /// &lt;p&gt;A description that makes the build project easy to identify.&lt;/p&gt;
  final pulumi.Input<String?>? description,

  /// &lt;p&gt;The Key Management Service customer master key (CMK) to be used for encrypting the build output artifacts.&lt;/p&gt; &lt;note&gt; &lt;p&gt;You can use a cross-account KMS key to encrypt the build output artifacts if your service role has permission to that key. &lt;/p&gt; &lt;/note&gt; &lt;p&gt;You can specify either the Amazon Resource Name (ARN) of the CMK or, if available, the CMK's alias (using the format &lt;code&gt;alias/&lt;alias-name&gt;&lt;/code&gt;). If you don't specify a value, CodeBuild uses the managed CMK for Amazon Simple Storage Service (Amazon S3). &lt;/p&gt;
  final pulumi.Input<String?>? encryptionKey,

  /// &lt;p&gt;Information about the build environment for this build project.&lt;/p&gt;
  final pulumi.Input<ProjectEnvironmentResponse?>? environment,

  /// &lt;p&gt; An array of &lt;code&gt;ProjectFileSystemLocation&lt;/code&gt; objects for a CodeBuild build project. A &lt;code&gt;ProjectFileSystemLocation&lt;/code&gt; object specifies the &lt;code&gt;identifier&lt;/code&gt;, &lt;code&gt;location&lt;/code&gt;, &lt;code&gt;mountOptions&lt;/code&gt;, &lt;code&gt;mountPoint&lt;/code&gt;, and &lt;code&gt;type&lt;/code&gt; of a file system created using Amazon Elastic File System. &lt;/p&gt;
  final pulumi.Input<List<ProjectFileSystemLocationResponse>?>?
  fileSystemLocations,

  /// &lt;p&gt;When the build project's settings were last modified, expressed in Unix time format.&lt;/p&gt;
  final pulumi.Input<String?>? lastModified,

  /// &lt;p&gt;Information about logs for the build project. A project can create logs in CloudWatch Logs, an S3 bucket, or both. &lt;/p&gt;
  final pulumi.Input<LogsConfigResponse?>? logsConfig,

  /// &lt;p&gt;The name of the build project.&lt;/p&gt;
  final pulumi.Input<String?>? name,

  /// Property projectVisibility
  final pulumi.Input<ProjectVisibilityTypeEnumValueResponse?>?
  projectVisibility,

  /// &lt;p&gt;Contains the project identifier used with the public build APIs. &lt;/p&gt;
  final pulumi.Input<String?>? publicProjectAlias,

  /// &lt;p&gt;The number of minutes a build is allowed to be queued before it times out. &lt;/p&gt;
  final pulumi.Input<int?>? queuedTimeoutInMinutes,

  /// &lt;p&gt;The ARN of the IAM role that enables CodeBuild to access the CloudWatch Logs and Amazon S3 artifacts for the project's builds.&lt;/p&gt;
  final pulumi.Input<String?>? resourceAccessRole,

  /// &lt;p&gt;An array of &lt;code&gt;ProjectArtifacts&lt;/code&gt; objects. &lt;/p&gt;
  final pulumi.Input<List<ProjectArtifactsResponse>?>? secondaryArtifacts,

  /// &lt;p&gt;An array of &lt;code&gt;ProjectSourceVersion&lt;/code&gt; objects. If &lt;code&gt;secondarySourceVersions&lt;/code&gt; is specified at the build level, then they take over these &lt;code&gt;secondarySourceVersions&lt;/code&gt; (at the project level). &lt;/p&gt;
  final pulumi.Input<List<ProjectSourceVersionResponse>?>?
  secondarySourceVersions,

  /// &lt;p&gt;An array of &lt;code&gt;ProjectSource&lt;/code&gt; objects. &lt;/p&gt;
  final pulumi.Input<List<ProjectSourceResponse>?>? secondarySources,

  /// &lt;p&gt;The ARN of the IAM role that enables CodeBuild to interact with dependent Amazon Web Services services on behalf of the Amazon Web Services account.&lt;/p&gt;
  final pulumi.Input<String?>? serviceRole,

  /// &lt;p&gt;Information about the build input source code for this build project.&lt;/p&gt;
  final pulumi.Input<ProjectSourceResponse?>? source,

  /// &lt;p&gt;A version of the build input to be built for this project. If not specified, the latest version is used. If specified, it must be one of:&lt;/p&gt; &lt;ul&gt; &lt;li&gt; &lt;p&gt;For CodeCommit: the commit ID, branch, or Git tag to use.&lt;/p&gt; &lt;/li&gt; &lt;li&gt; &lt;p&gt;For GitHub: the commit ID, pull request ID, branch name, or tag name that corresponds to the version of the source code you want to build. If a pull request ID is specified, it must use the format &lt;code&gt;pr/pull-request-ID&lt;/code&gt; (for example &lt;code&gt;pr/25&lt;/code&gt;). If a branch name is specified, the branch's HEAD commit ID is used. If not specified, the default branch's HEAD commit ID is used.&lt;/p&gt; &lt;/li&gt; &lt;li&gt; &lt;p&gt;For Bitbucket: the commit ID, branch name, or tag name that corresponds to the version of the source code you want to build. If a branch name is specified, the branch's HEAD commit ID is used. If not specified, the default branch's HEAD commit ID is used.&lt;/p&gt; &lt;/li&gt; &lt;li&gt; &lt;p&gt;For Amazon S3: the version ID of the object that represents the build input ZIP file to use.&lt;/p&gt; &lt;/li&gt; &lt;/ul&gt; &lt;p&gt;If &lt;code&gt;sourceVersion&lt;/code&gt; is specified at the build level, then that version takes precedence over this &lt;code&gt;sourceVersion&lt;/code&gt; (at the project level). &lt;/p&gt; &lt;p&gt;For more information, see &lt;a href='https://docs.aws.amazon.com/codebuild/latest/userguide/sample-source-version.html'&gt;Source Version Sample with CodeBuild&lt;/a&gt; in the &lt;i&gt;CodeBuild User Guide&lt;/i&gt;. &lt;/p&gt;
  final pulumi.Input<String?>? sourceVersion,

  /// &lt;p&gt;A list of tag key and value pairs associated with this build project.&lt;/p&gt; &lt;p&gt;These tags are available for use by Amazon Web Services services that support CodeBuild build project tags.&lt;/p&gt;
  final pulumi.Input<List<TagResponse>?>? tags,

  /// &lt;p&gt;How long, in minutes, from 5 to 480 (8 hours), for CodeBuild to wait before timing out any related build that did not get marked as completed. The default is 60 minutes.&lt;/p&gt;
  final pulumi.Input<int?>? timeoutInMinutes,

  /// &lt;p&gt;Information about the VPC configuration that CodeBuild accesses.&lt;/p&gt;
  final pulumi.Input<VpcConfigResponse?>? vpcConfig,

  /// &lt;p&gt;Information about a webhook that connects repository events to a build project in CodeBuild.&lt;/p&gt;
  final pulumi.Input<WebhookResponse?>? webhook,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'artifacts':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectArtifactsResponse,
            Map<String, dynamic>
          >(artifacts, (value) => value.toMap()),
      'badge':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectBadgeResponse,
            Map<String, dynamic>
          >(badge, (value) => value.toMap()),
      'buildBatchConfig':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectBuildBatchConfigResponse,
            Map<String, dynamic>
          >(buildBatchConfig, (value) => value.toMap()),
      'cache':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectCacheResponse,
            Map<String, dynamic>
          >(cache, (value) => value.toMap()),
      'concurrentBuildLimit': ?concurrentBuildLimit,
      'created': ?created,
      'description': ?description,
      'encryptionKey': ?encryptionKey,
      'environment':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectEnvironmentResponse,
            Map<String, dynamic>
          >(environment, (value) => value.toMap()),
      'fileSystemLocations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectFileSystemLocationResponse>,
            List<Map<String, dynamic>>
          >(
            fileSystemLocations,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectFileSystemLocationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'lastModified': ?lastModified,
      'logsConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LogsConfigResponse,
            Map<String, dynamic>
          >(logsConfig, (value) => value.toMap()),
      'name': ?name,
      'projectVisibility':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectVisibilityTypeEnumValueResponse,
            Map<String, dynamic>
          >(projectVisibility, (value) => value.toMap()),
      'publicProjectAlias': ?publicProjectAlias,
      'queuedTimeoutInMinutes': ?queuedTimeoutInMinutes,
      'resourceAccessRole': ?resourceAccessRole,
      'secondaryArtifacts':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectArtifactsResponse>,
            List<Map<String, dynamic>>
          >(
            secondaryArtifacts,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectArtifactsResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondarySourceVersions':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectSourceVersionResponse>,
            List<Map<String, dynamic>>
          >(
            secondarySourceVersions,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectSourceVersionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'secondarySources':
          ?pulumi.Input.mapOptionalInputValue<
            List<ProjectSourceResponse>,
            List<Map<String, dynamic>>
          >(
            secondarySources,
            (value) =>
                pulumi.Input.encodeList<
                  ProjectSourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'serviceRole': ?serviceRole,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            ProjectSourceResponse,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'sourceVersion': ?sourceVersion,
      'tags':
          ?pulumi.Input.mapOptionalInputValue<
            List<TagResponse>,
            List<Map<String, dynamic>>
          >(
            tags,
            (value) =>
                pulumi.Input.encodeList<TagResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'timeoutInMinutes': ?timeoutInMinutes,
      'vpcConfig':
          ?pulumi.Input.mapOptionalInputValue<
            VpcConfigResponse,
            Map<String, dynamic>
          >(vpcConfig, (value) => value.toMap()),
      'webhook':
          ?pulumi.Input.mapOptionalInputValue<
            WebhookResponse,
            Map<String, dynamic>
          >(webhook, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      artifacts: pulumi.decodeOptionalObjectInput(
        map['artifacts'],
        ProjectArtifactsResponse.fromMap,
      ),
      badge: pulumi.decodeOptionalObjectInput(
        map['badge'],
        ProjectBadgeResponse.fromMap,
      ),
      buildBatchConfig: pulumi.decodeOptionalObjectInput(
        map['buildBatchConfig'],
        ProjectBuildBatchConfigResponse.fromMap,
      ),
      cache: pulumi.decodeOptionalObjectInput(
        map['cache'],
        ProjectCacheResponse.fromMap,
      ),
      concurrentBuildLimit: pulumi.decodeOptionalInput(
        map['concurrentBuildLimit'],
        pulumi.decodeInt,
      ),
      created: pulumi.decodeOptionalInput(map['created'], pulumi.decodeString),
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
        ProjectEnvironmentResponse.fromMap,
      ),
      fileSystemLocations: pulumi.decodeOptionalInput(
        map['fileSystemLocations'],
        (value) => pulumi.decodeObjectList(
          value,
          ProjectFileSystemLocationResponse.fromMap,
        ),
      ),
      lastModified: pulumi.decodeOptionalInput(
        map['lastModified'],
        pulumi.decodeString,
      ),
      logsConfig: pulumi.decodeOptionalObjectInput(
        map['logsConfig'],
        LogsConfigResponse.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      projectVisibility: pulumi.decodeOptionalObjectInput(
        map['projectVisibility'],
        ProjectVisibilityTypeEnumValueResponse.fromMap,
      ),
      publicProjectAlias: pulumi.decodeOptionalInput(
        map['publicProjectAlias'],
        pulumi.decodeString,
      ),
      queuedTimeoutInMinutes: pulumi.decodeOptionalInput(
        map['queuedTimeoutInMinutes'],
        pulumi.decodeInt,
      ),
      resourceAccessRole: pulumi.decodeOptionalInput(
        map['resourceAccessRole'],
        pulumi.decodeString,
      ),
      secondaryArtifacts: pulumi.decodeOptionalInput(
        map['secondaryArtifacts'],
        (value) =>
            pulumi.decodeObjectList(value, ProjectArtifactsResponse.fromMap),
      ),
      secondarySourceVersions: pulumi.decodeOptionalInput(
        map['secondarySourceVersions'],
        (value) => pulumi.decodeObjectList(
          value,
          ProjectSourceVersionResponse.fromMap,
        ),
      ),
      secondarySources: pulumi.decodeOptionalInput(
        map['secondarySources'],
        (value) =>
            pulumi.decodeObjectList(value, ProjectSourceResponse.fromMap),
      ),
      serviceRole: pulumi.decodeOptionalInput(
        map['serviceRole'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        ProjectSourceResponse.fromMap,
      ),
      sourceVersion: pulumi.decodeOptionalInput(
        map['sourceVersion'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeObjectList(value, TagResponse.fromMap),
      ),
      timeoutInMinutes: pulumi.decodeOptionalInput(
        map['timeoutInMinutes'],
        pulumi.decodeInt,
      ),
      vpcConfig: pulumi.decodeOptionalObjectInput(
        map['vpcConfig'],
        VpcConfigResponse.fromMap,
      ),
      webhook: pulumi.decodeOptionalObjectInput(
        map['webhook'],
        WebhookResponse.fromMap,
      ),
    );
  }
}
