// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_integrations_git_hub_enterprise_integration_args_doc}
/// The set of arguments for GitHubEnterpriseIntegration.
/// {@endtemplate}
/// {@macro pulumi_api_integrations_git_hub_enterprise_integration_args_doc}
class const GitHubEnterpriseIntegrationArgs({
  /// Whether to disable code access for AI reviews
  final pulumi.Input<bool?>? disableCodeAccessForReviews,

  /// Whether to disable detailed property-level diffs in PR comments
  final pulumi.Input<bool?>? disableDetailedDiff,

  /// Whether to disable PR comments while a pull request is in draft
  final pulumi.Input<bool?>? disableDraftPRComments,

  /// Whether to disable Neo AI summaries on PRs
  final pulumi.Input<bool?>? disableNeoSummaries,

  /// Whether to disable PR comments from the Pulumi GitHub App
  final pulumi.Input<bool?>? disablePRComments,

  /// Whether per-user (individual) GitHub Enterprise authentication is enabled. Only applies to self-hosted GitHub Enterprise installations.
  final pulumi.Input<bool?>? individualAuthEnabled,

  /// The GitHub Enterprise integration identifier
  required final pulumi.Input<String> integrationId,

  /// The organization name
  required final pulumi.Input<String> orgName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableCodeAccessForReviews': ?disableCodeAccessForReviews,
      'disableDetailedDiff': ?disableDetailedDiff,
      'disableDraftPRComments': ?disableDraftPRComments,
      'disableNeoSummaries': ?disableNeoSummaries,
      'disablePRComments': ?disablePRComments,
      'individualAuthEnabled': ?individualAuthEnabled,
      'integrationId': integrationId,
      'orgName': orgName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableCodeAccessForReviews: pulumi.decodeOptionalInput(
        map['disableCodeAccessForReviews'],
        pulumi.decodeBool,
      ),
      disableDetailedDiff: pulumi.decodeOptionalInput(
        map['disableDetailedDiff'],
        pulumi.decodeBool,
      ),
      disableDraftPRComments: pulumi.decodeOptionalInput(
        map['disableDraftPRComments'],
        pulumi.decodeBool,
      ),
      disableNeoSummaries: pulumi.decodeOptionalInput(
        map['disableNeoSummaries'],
        pulumi.decodeBool,
      ),
      disablePRComments: pulumi.decodeOptionalInput(
        map['disablePRComments'],
        pulumi.decodeBool,
      ),
      individualAuthEnabled: pulumi.decodeOptionalInput(
        map['individualAuthEnabled'],
        pulumi.decodeBool,
      ),
      integrationId: pulumi.decodeInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
    );
  }
}
