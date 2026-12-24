// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering Branch resources.
class const BranchState({
  /// Unique ID for an Amplify app.
  final pulumi.Input<String?>? appId,

  /// ARN for the branch.
  final pulumi.Input<String?>? arn,

  /// A list of custom resources that are linked to this branch.
  final pulumi.Input<List<String>?>? associatedResources,

  /// ARN for a backend environment that is part of an Amplify app.
  final pulumi.Input<String?>? backendEnvironmentArn,

  /// Basic authorization credentials for the branch.
  final pulumi.Input<String?>? basicAuthCredentials,

  /// Name for the branch.
  final pulumi.Input<String?>? branchName,

  /// Custom domains for the branch.
  final pulumi.Input<List<String>?>? customDomains,

  /// Description for the branch.
  final pulumi.Input<String?>? description,

  /// Destination branch if the branch is a pull request branch.
  final pulumi.Input<String?>? destinationBranch,

  /// Display name for a branch. This is used as the default domain prefix.
  final pulumi.Input<String?>? displayName,

  /// Enables auto building for the branch.
  final pulumi.Input<bool?>? enableAutoBuild,

  /// Enables basic authorization for the branch.
  final pulumi.Input<bool?>? enableBasicAuth,

  /// Enables notifications for the branch.
  final pulumi.Input<bool?>? enableNotification,

  /// Enables performance mode for the branch.
  final pulumi.Input<bool?>? enablePerformanceMode,

  /// Enables pull request previews for this branch.
  final pulumi.Input<bool?>? enablePullRequestPreview,

  /// Enables skew protection for the branch.
  final pulumi.Input<bool?>? enableSkewProtection,

  /// Environment variables for the branch.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// Framework for the branch.
  final pulumi.Input<String?>? framework,

  /// Amplify environment name for the pull request.
  final pulumi.Input<String?>? pullRequestEnvironmentName,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Source branch if the branch is a pull request branch.
  final pulumi.Input<String?>? sourceBranch,

  /// Describes the current stage for the branch. Valid values: `PRODUCTION`, `BETA`, `DEVELOPMENT`, `EXPERIMENTAL`, `PULL_REQUEST`.
  final pulumi.Input<String?>? stage,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// Content Time To Live (TTL) for the website in seconds.
  final pulumi.Input<String?>? ttl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'arn': ?arn,
      'associatedResources': ?associatedResources,
      'backendEnvironmentArn': ?backendEnvironmentArn,
      'basicAuthCredentials': ?basicAuthCredentials,
      'branchName': ?branchName,
      'customDomains': ?customDomains,
      'description': ?description,
      'destinationBranch': ?destinationBranch,
      'displayName': ?displayName,
      'enableAutoBuild': ?enableAutoBuild,
      'enableBasicAuth': ?enableBasicAuth,
      'enableNotification': ?enableNotification,
      'enablePerformanceMode': ?enablePerformanceMode,
      'enablePullRequestPreview': ?enablePullRequestPreview,
      'enableSkewProtection': ?enableSkewProtection,
      'environmentVariables': ?environmentVariables,
      'framework': ?framework,
      'pullRequestEnvironmentName': ?pullRequestEnvironmentName,
      'region': ?region,
      'sourceBranch': ?sourceBranch,
      'stage': ?stage,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'ttl': ?ttl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      associatedResources: pulumi.decodeOptionalInput(
        map['associatedResources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      backendEnvironmentArn: pulumi.decodeOptionalInput(
        map['backendEnvironmentArn'],
        pulumi.decodeString,
      ),
      basicAuthCredentials: pulumi.decodeOptionalInput(
        map['basicAuthCredentials'],
        pulumi.decodeString,
      ),
      branchName: pulumi.decodeOptionalInput(
        map['branchName'],
        pulumi.decodeString,
      ),
      customDomains: pulumi.decodeOptionalInput(
        map['customDomains'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      destinationBranch: pulumi.decodeOptionalInput(
        map['destinationBranch'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      enableAutoBuild: pulumi.decodeOptionalInput(
        map['enableAutoBuild'],
        pulumi.decodeBool,
      ),
      enableBasicAuth: pulumi.decodeOptionalInput(
        map['enableBasicAuth'],
        pulumi.decodeBool,
      ),
      enableNotification: pulumi.decodeOptionalInput(
        map['enableNotification'],
        pulumi.decodeBool,
      ),
      enablePerformanceMode: pulumi.decodeOptionalInput(
        map['enablePerformanceMode'],
        pulumi.decodeBool,
      ),
      enablePullRequestPreview: pulumi.decodeOptionalInput(
        map['enablePullRequestPreview'],
        pulumi.decodeBool,
      ),
      enableSkewProtection: pulumi.decodeOptionalInput(
        map['enableSkewProtection'],
        pulumi.decodeBool,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      framework: pulumi.decodeOptionalInput(
        map['framework'],
        pulumi.decodeString,
      ),
      pullRequestEnvironmentName: pulumi.decodeOptionalInput(
        map['pullRequestEnvironmentName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      sourceBranch: pulumi.decodeOptionalInput(
        map['sourceBranch'],
        pulumi.decodeString,
      ),
      stage: pulumi.decodeOptionalInput(map['stage'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      ttl: pulumi.decodeOptionalInput(map['ttl'], pulumi.decodeString),
    );
  }
}
