// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ClusterClusterConfigAutoscalingConfig({
  /// The autoscaling policy used by the cluster.
  ///
  /// Only resource names including projectid and location (region) are valid. Examples:
  ///
  /// `https://www.googleapis.com/compute/v1/projects/[projectId]/locations/[dataprocRegion]/autoscalingPolicies/[policyId]`
  /// `projects/[projectId]/locations/[dataprocRegion]/autoscalingPolicies/[policyId]`
  /// Note that the policy must be in the same project and Cloud Dataproc region.
  ///
  /// - - -
  required final pulumi.Input<String> policyUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'policyUri': policyUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      policyUri: pulumi.decodeInput(map['policyUri'], pulumi.decodeString),
    );
  }
}
