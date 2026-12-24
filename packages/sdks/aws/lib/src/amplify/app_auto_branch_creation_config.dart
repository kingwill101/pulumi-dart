// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppAutoBranchCreationConfig({
  /// Basic authorization credentials for the autocreated branch.
  final pulumi.Input<String?>? basicAuthCredentials,

  /// Build specification (build spec) for the autocreated branch.
  final pulumi.Input<String?>? buildSpec,

  /// Enables auto building for the autocreated branch.
  final pulumi.Input<bool?>? enableAutoBuild,

  /// Enables basic authorization for the autocreated branch.
  final pulumi.Input<bool?>? enableBasicAuth,

  /// Enables performance mode for the branch.
  final pulumi.Input<bool?>? enablePerformanceMode,

  /// Enables pull request previews for the autocreated branch.
  final pulumi.Input<bool?>? enablePullRequestPreview,

  /// Environment variables for the autocreated branch.
  final pulumi.Input<Map<String, String>?>? environmentVariables,

  /// Framework for the autocreated branch.
  final pulumi.Input<String?>? framework,

  /// Amplify environment name for the pull request.
  final pulumi.Input<String?>? pullRequestEnvironmentName,

  /// Describes the current stage for the autocreated branch. Valid values: `PRODUCTION`, `BETA`, `DEVELOPMENT`, `EXPERIMENTAL`, `PULL_REQUEST`.
  final pulumi.Input<String?>? stage,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'basicAuthCredentials': ?basicAuthCredentials,
      'buildSpec': ?buildSpec,
      'enableAutoBuild': ?enableAutoBuild,
      'enableBasicAuth': ?enableBasicAuth,
      'enablePerformanceMode': ?enablePerformanceMode,
      'enablePullRequestPreview': ?enablePullRequestPreview,
      'environmentVariables': ?environmentVariables,
      'framework': ?framework,
      'pullRequestEnvironmentName': ?pullRequestEnvironmentName,
      'stage': ?stage,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      basicAuthCredentials: pulumi.decodeOptionalInput(
        map['basicAuthCredentials'],
        pulumi.decodeString,
      ),
      buildSpec: pulumi.decodeOptionalInput(
        map['buildSpec'],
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
      enablePerformanceMode: pulumi.decodeOptionalInput(
        map['enablePerformanceMode'],
        pulumi.decodeBool,
      ),
      enablePullRequestPreview: pulumi.decodeOptionalInput(
        map['enablePullRequestPreview'],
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
      stage: pulumi.decodeOptionalInput(map['stage'], pulumi.decodeString),
    );
  }
}
