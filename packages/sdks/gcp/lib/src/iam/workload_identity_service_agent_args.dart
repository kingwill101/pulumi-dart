// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_iam_workload_identity_service_agent_workload_identity_service_agent_args_doc}
/// The set of arguments for WorkloadIdentityServiceAgent.
/// {@endtemplate}
/// {@macro pulumi_iam_workload_identity_service_agent_workload_identity_service_agent_args_doc}
class const WorkloadIdentityServiceAgentArgs({
  /// The parent resource path.
  required final pulumi.Input<String> parent,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'parent': parent};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(parent: pulumi.decodeInput(map['parent'], pulumi.decodeString));
  }
}
