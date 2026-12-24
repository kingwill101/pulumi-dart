// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// The deployment status summary for all deployments created by the remediation.
class const RemediationDeploymentSummaryResponse({
  /// The number of deployments required by the remediation that have failed.
  required final pulumi.Input<int> failedDeployments,

  /// The number of deployments required by the remediation that have succeeded.
  required final pulumi.Input<int> successfulDeployments,

  /// The number of deployments required by the remediation.
  required final pulumi.Input<int> totalDeployments,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'failedDeployments': failedDeployments,
      'successfulDeployments': successfulDeployments,
      'totalDeployments': totalDeployments,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      failedDeployments: pulumi.decodeInput(
        map['failedDeployments'],
        pulumi.decodeInt,
      ),
      successfulDeployments: pulumi.decodeInput(
        map['successfulDeployments'],
        pulumi.decodeInt,
      ),
      totalDeployments: pulumi.decodeInput(
        map['totalDeployments'],
        pulumi.decodeInt,
      ),
    );
  }
}
