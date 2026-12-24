// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_exec_enforce.dart';
import 'v2_policy_orchestrator_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_exec_validate.dart';

class const V2PolicyOrchestratorOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExec({
  /// A file or script to execute.
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecEnforce?
  >?
  enforce,

  /// A file or script to execute.
  /// Structure is documented below.
  required final pulumi.Input<
    V2PolicyOrchestratorOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidate
  >
  validate,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enforce':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecEnforce,
            Map<String, dynamic>
          >(enforce, (value) => value.toMap()),
      'validate':
          pulumi.Input.mapInputValue<
            V2PolicyOrchestratorOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidate,
            Map<String, dynamic>
          >(validate, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enforce: pulumi.decodeOptionalObjectInput(
        map['enforce'],
        V2PolicyOrchestratorOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecEnforce
            .fromMap,
      ),
      validate: pulumi.decodeObjectInput(
        map['validate'],
        V2PolicyOrchestratorOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidate
            .fromMap,
      ),
    );
  }
}
