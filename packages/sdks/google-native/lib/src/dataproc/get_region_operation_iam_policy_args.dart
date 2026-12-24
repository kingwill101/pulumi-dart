// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_dataproc_v1_get_region_operation_iam_policy_args_doc}
/// Arguments for getRegionOperationIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_dataproc_v1_get_region_operation_iam_policy_args_doc}
class const GetRegionOperationIamPolicyArgs({
  required final pulumi.Input<String> operationId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> regionId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'operationId': operationId,
      'project': ?project,
      'regionId': regionId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      operationId: pulumi.decodeInput(map['operationId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      regionId: pulumi.decodeInput(map['regionId'], pulumi.decodeString),
    );
  }
}
