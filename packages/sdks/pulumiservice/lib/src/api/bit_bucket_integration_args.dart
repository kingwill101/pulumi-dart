// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_api_integrations_bit_bucket_integration_args_doc}
/// The set of arguments for BitBucketIntegration.
/// {@endtemplate}
/// {@macro pulumi_api_integrations_bit_bucket_integration_args_doc}
class const BitBucketIntegrationArgs({
  /// If true, disable detailed property-level diffs in PR comments.
  final pulumi.Input<bool?>? disableDetailedDiff,

  /// If true, disable Neo AI-generated deployment summaries in PR comments.
  final pulumi.Input<bool?>? disableNeoSummaries,

  /// If true, disable automatic PR comments on deployments.
  final pulumi.Input<bool?>? disablePRComments,

  /// The BitBucket integration identifier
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
