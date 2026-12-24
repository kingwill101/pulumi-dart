// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'webhook_filter_group.dart';
import 'webhook_pull_request_build_policy.dart';
import 'webhook_scope_configuration.dart';

/// Input properties used for looking up and filtering Webhook resources.
class const WebhookState({
  /// A regular expression used to determine which branches get built. Default is all branches are built. We recommend using `filterGroup` over `branchFilter`.
  final pulumi.Input<String?>? branchFilter,

  /// Type of build this webhook triggers. Valid values: `BUILD`, `BUILD_BATCH`, `RUNNER_BUILDKITE_BUILD`. `RUNNER_BUILDKITE_BUILD` is available only for `NO_SOURCE` projects configured for Buildkite runner builds.
  final pulumi.Input<String?>? buildType,

  /// Information about the webhook's trigger. See filterGroup for details.
  final pulumi.Input<List<WebhookFilterGroup>?>? filterGroups,

  /// If true, CodeBuild doesn't create a webhook in GitHub and instead returns `payloadUrl` and `secret` values for the webhook. The `payloadUrl` and `secret` values in the output can be used to manually create a webhook within GitHub.
  final pulumi.Input<bool?>? manualCreation,

  /// The CodeBuild endpoint where webhook events are sent.
  final pulumi.Input<String?>? payloadUrl,

  /// The name of the build project.
  final pulumi.Input<String?>? projectName,

  /// Defines comment-based approval requirements for triggering builds on pull requests. See pullRequestBuildPolicy for details.
  final pulumi.Input<WebhookPullRequestBuildPolicy?>? pullRequestBuildPolicy,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Scope configuration for global or organization webhooks. See scopeConfiguration for details.
  final pulumi.Input<WebhookScopeConfiguration?>? scopeConfiguration,

  /// The secret token of the associated repository. Not returned by the CodeBuild API for all source types.
  final pulumi.Input<String?>? secret,

  /// The URL to the webhook.
  final pulumi.Input<String?>? url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'branchFilter': ?branchFilter,
      'buildType': ?buildType,
      'filterGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<WebhookFilterGroup>,
            List<Map<String, dynamic>>
          >(
            filterGroups,
            (value) =>
                pulumi.Input.encodeList<
                  WebhookFilterGroup,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'manualCreation': ?manualCreation,
      'payloadUrl': ?payloadUrl,
      'projectName': ?projectName,
      'pullRequestBuildPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            WebhookPullRequestBuildPolicy,
            Map<String, dynamic>
          >(pullRequestBuildPolicy, (value) => value.toMap()),
      'region': ?region,
      'scopeConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            WebhookScopeConfiguration,
            Map<String, dynamic>
          >(scopeConfiguration, (value) => value.toMap()),
      'secret': ?secret,
      'url': ?url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      branchFilter: pulumi.decodeOptionalInput(
        map['branchFilter'],
        pulumi.decodeString,
      ),
      buildType: pulumi.decodeOptionalInput(
        map['buildType'],
        pulumi.decodeString,
      ),
      filterGroups: pulumi.decodeOptionalInput(
        map['filterGroups'],
        (value) => pulumi.decodeObjectList(value, WebhookFilterGroup.fromMap),
      ),
      manualCreation: pulumi.decodeOptionalInput(
        map['manualCreation'],
        pulumi.decodeBool,
      ),
      payloadUrl: pulumi.decodeOptionalInput(
        map['payloadUrl'],
        pulumi.decodeString,
      ),
      projectName: pulumi.decodeOptionalInput(
        map['projectName'],
        pulumi.decodeString,
      ),
      pullRequestBuildPolicy: pulumi.decodeOptionalObjectInput(
        map['pullRequestBuildPolicy'],
        WebhookPullRequestBuildPolicy.fromMap,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      scopeConfiguration: pulumi.decodeOptionalObjectInput(
        map['scopeConfiguration'],
        WebhookScopeConfiguration.fromMap,
      ),
      secret: pulumi.decodeOptionalInput(map['secret'], pulumi.decodeString),
      url: pulumi.decodeOptionalInput(map['url'], pulumi.decodeString),
    );
  }
}
