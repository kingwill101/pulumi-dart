// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// GCP configuration for Deployments OIDC. Pulumi ESC is the recommended way to supply cloud credentials to Pulumi Deployments. See [Supplying Cloud Credentials to Pulumi Deployments](https://www.pulumi.com/docs/deployments/guides/cloud-credentials/).
class const GCPOIDCConfiguration({
  /// The GCP project number, a numeric value such as `123456789012`. This is not the project ID (such as `my-project`). To look up the number, run `gcloud projects describe &lt;project-id&gt; --format='value(projectNumber)'`.
  final pulumi.Input<String?>? projectId,

  /// The GCP project number, a numeric value such as `123456789012`. This is not the project ID (such as `my-project`). To look up the number, run `gcloud projects describe &lt;project-id&gt; --format='value(projectNumber)'`.
  final pulumi.Input<String?>? projectNumber,

  /// The ID of the identity provider associated with the workload pool.
  required final pulumi.Input<String> providerId,

  /// The region of the GCP project.
  final pulumi.Input<String?>? region,

  /// The email address of the service account to use.
  required final pulumi.Input<String> serviceAccount,

  /// The lifetime of the temporary credentials in “XhYmZs” format.
  final pulumi.Input<String?>? tokenLifetime,

  /// The ID of the workload pool to use.
  required final pulumi.Input<String> workloadPoolId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'projectId': ?projectId,
      'projectNumber': ?projectNumber,
      'providerId': providerId,
      'region': ?region,
      'serviceAccount': serviceAccount,
      'tokenLifetime': ?tokenLifetime,
      'workloadPoolId': workloadPoolId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      projectNumber: pulumi.decodeOptionalInput(
        map['projectNumber'],
        pulumi.decodeString,
      ),
      providerId: pulumi.decodeInput(map['providerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      serviceAccount: pulumi.decodeInput(
        map['serviceAccount'],
        pulumi.decodeString,
      ),
      tokenLifetime: pulumi.decodeOptionalInput(
        map['tokenLifetime'],
        pulumi.decodeString,
      ),
      workloadPoolId: pulumi.decodeInput(
        map['workloadPoolId'],
        pulumi.decodeString,
      ),
    );
  }
}
