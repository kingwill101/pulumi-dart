// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_for_organization_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_exec_validate_file_gcs.dart';
import 'v2_policy_orchestrator_for_organization_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_exec_validate_file_remote.dart';

class const V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFile({
  /// Defaults to false. When false, files are subject to validations
  /// based on the file type:
  /// Remote: A checksum must be specified.
  /// Cloud Storage: An object generation number must be specified.
  final pulumi.Input<bool?>? allowInsecure,

  /// Specifies a file available as a Cloud Storage Object.
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFileGcs?
  >?
  gcs,

  /// A local path within the VM to use.
  final pulumi.Input<String?>? localPath,

  /// Specifies a file available via some URI.
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFileRemote?
  >?
  remote,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowInsecure': ?allowInsecure,
      'gcs':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFileGcs,
            Map<String, dynamic>
          >(gcs, (value) => value.toMap()),
      'localPath': ?localPath,
      'remote':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFileRemote,
            Map<String, dynamic>
          >(remote, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowInsecure: pulumi.decodeOptionalInput(
        map['allowInsecure'],
        pulumi.decodeBool,
      ),
      gcs: pulumi.decodeOptionalObjectInput(
        map['gcs'],
        V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFileGcs
            .fromMap,
      ),
      localPath: pulumi.decodeOptionalInput(
        map['localPath'],
        pulumi.decodeString,
      ),
      remote: pulumi.decodeOptionalObjectInput(
        map['remote'],
        V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFileRemote
            .fromMap,
      ),
    );
  }
}
