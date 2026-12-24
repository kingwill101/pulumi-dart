// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataproc_v1_get_region_cluster_iam_policy_args_doc}
/// Arguments for getRegionClusterIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_dataproc_v1_get_region_cluster_iam_policy_args_doc}
class const GetRegionClusterIamPolicyArgs({
  required final pulumi.Input<String> clusterId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> regionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clusterId': clusterId,
      'project': ?project,
      'regionId': regionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clusterId: pulumi.decodeInput(map['clusterId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      regionId: pulumi.decodeInput(map['regionId'], pulumi.decodeString),
    );
  }
}
