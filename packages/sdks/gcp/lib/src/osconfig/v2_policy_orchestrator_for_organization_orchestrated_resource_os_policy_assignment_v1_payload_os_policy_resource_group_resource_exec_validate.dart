// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'v2_policy_orchestrator_for_organization_orchestrated_resource_os_policy_assignment_v1_payload_os_policy_resource_group_resource_exec_validate_file.dart';

class const V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidate({
  /// Optional arguments to pass to the source during execution.
  final pulumi.Input<List<String>?>? args,

  /// A remote or local file.
  /// Structure is documented below.
  final pulumi.Input<
    V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFile?
  >?
  file,

  /// Required. The script interpreter to use.
  /// Possible values:
  /// INTERPRETER_UNSPECIFIED
  /// NONE
  /// SHELL
  /// POWERSHELL
  required final pulumi.Input<String> interpreter,

  /// Only recorded for enforce Exec.
  /// Path to an output file (that is created by this Exec) whose
  /// content will be recorded in OSPolicyResourceCompliance after a
  /// successful run. Absence or failure to read this file will result in
  /// this ExecResource being non-compliant. Output file size is limited to
  /// 500K bytes.
  final pulumi.Input<String?>? outputFilePath,

  /// An inline script.
  /// The size of the script is limited to 32KiB.
  final pulumi.Input<String?>? script,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'args': ?args,
      'file':
          ?pulumi.Input.mapOptionalInputValue<
            V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFile,
            Map<String, dynamic>
          >(file, (value) => value.toMap()),
      'interpreter': interpreter,
      'outputFilePath': ?outputFilePath,
      'script': ?script,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      args: pulumi.decodeOptionalInput(
        map['args'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      file: pulumi.decodeOptionalObjectInput(
        map['file'],
        V2PolicyOrchestratorForOrganizationOrchestratedResourceOsPolicyAssignmentV1PayloadOsPolicyResourceGroupResourceExecValidateFile
            .fromMap,
      ),
      interpreter: pulumi.decodeInput(map['interpreter'], pulumi.decodeString),
      outputFilePath: pulumi.decodeOptionalInput(
        map['outputFilePath'],
        pulumi.decodeString,
      ),
      script: pulumi.decodeOptionalInput(map['script'], pulumi.decodeString),
    );
  }
}
