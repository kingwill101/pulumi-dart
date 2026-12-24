// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_servicedirectory_v1beta1_get_namespace_workload_iam_policy_args_doc}
/// Arguments for getNamespaceWorkloadIamPolicy.
/// {@endtemplate}
/// {@macro pulumi_servicedirectory_v1beta1_get_namespace_workload_iam_policy_args_doc}
class const GetNamespaceWorkloadIamPolicyArgs({
  required final pulumi.Input<String> location,
  required final pulumi.Input<String> namespaceId,
  final pulumi.Input<String?>? project,
  required final pulumi.Input<String> workloadId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': location,
      'namespaceId': namespaceId,
      'project': ?project,
      'workloadId': workloadId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeInput(map['location'], pulumi.decodeString),
      namespaceId: pulumi.decodeInput(map['namespaceId'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      workloadId: pulumi.decodeInput(map['workloadId'], pulumi.decodeString),
    );
  }
}
