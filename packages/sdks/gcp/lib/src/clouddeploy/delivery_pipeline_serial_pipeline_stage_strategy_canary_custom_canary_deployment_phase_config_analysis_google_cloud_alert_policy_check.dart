// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DeliveryPipelineSerialPipelineStageStrategyCanaryCustomCanaryDeploymentPhaseConfigAnalysisGoogleCloudAlertPolicyCheck({
  /// Required. The Cloud Monitoring Alert Policies to check for active alerts. Format is `projects/{project}/alertPolicies/{alert_policy}`.
  required final pulumi.Input<List<String>> alertPolicies,

  /// Required. The ID of the analysis check.
  required final pulumi.Input<String> id,

  /// Optional. A set of labels to filter active alerts. If set, only alerts having all of the specified labels will be considered. Otherwise, all active alerts will be considered.
  final pulumi.Input<Map<String, String>?>? labels,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'alertPolicies': alertPolicies,
      'id': id,
      'labels': ?labels,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      alertPolicies: pulumi.decodeInput(
        map['alertPolicies'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
