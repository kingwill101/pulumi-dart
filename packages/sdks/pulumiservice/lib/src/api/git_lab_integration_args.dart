// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_integrations_git_lab_integration_args_doc}
/// The set of arguments for GitLabIntegration.
/// {@endtemplate}
/// {@macro pulumi_api_integrations_git_lab_integration_args_doc}
class const GitLabIntegrationArgs({
  /// Whether detailed property-level diffs are disabled for PR comments.
  final pulumi.Input<bool?>? disableDetailedDiff,

  /// Whether Neo AI summaries are disabled for this integration.
  final pulumi.Input<bool?>? disableNeoSummaries,

  /// Whether PR comments are disabled for this integration.
  final pulumi.Input<bool?>? disablePRComments,

  /// The GitLab integration identifier
  required final pulumi.Input<String> integrationId,

  /// The organization name
  required final pulumi.Input<String> orgName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableDetailedDiff': ?disableDetailedDiff,
      'disableNeoSummaries': ?disableNeoSummaries,
      'disablePRComments': ?disablePRComments,
      'integrationId': integrationId,
      'orgName': orgName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableDetailedDiff: pulumi.decodeOptionalInput(
        map['disableDetailedDiff'],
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
      integrationId: pulumi.decodeInput(
        map['integrationId'],
        pulumi.decodeString,
      ),
      orgName: pulumi.decodeInput(map['orgName'], pulumi.decodeString),
    );
  }
}
