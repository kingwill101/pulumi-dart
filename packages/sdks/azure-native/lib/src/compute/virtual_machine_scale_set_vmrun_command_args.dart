// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'run_command_input_parameter.dart';
import 'run_command_managed_identity.dart';
import 'virtual_machine_run_command_script_source.dart';

/// {@template pulumi_compute_virtual_machine_scale_set_vmrun_command_args_doc}
/// The set of arguments for VirtualMachineScaleSetVMRunCommand.
/// {@endtemplate}
/// {@macro pulumi_compute_virtual_machine_scale_set_vmrun_command_args_doc}
class const VirtualMachineScaleSetVMRunCommandArgs({
  /// Optional. If set to true, provisioning will complete as soon as the script starts and will not wait for script to complete.
  final pulumi.Input<bool?>? asyncExecution,

  /// User-assigned managed identity that has access to errorBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  final pulumi.Input<RunCommandManagedIdentity?>? errorBlobManagedIdentity,

  /// Specifies the Azure storage blob where script error stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer errorBlobManagedIdentity parameter.
  final pulumi.Input<String?>? errorBlobUri,

  /// The name of the VirtualMachineScaleSetVM
  required final pulumi.Input<String> instanceId,

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// User-assigned managed identity that has access to outputBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  final pulumi.Input<RunCommandManagedIdentity?>? outputBlobManagedIdentity,

  /// Specifies the Azure storage blob where script output stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer outputBlobManagedIdentity parameter.
  final pulumi.Input<String?>? outputBlobUri,

  /// The parameters used by the script.
  final pulumi.Input<List<RunCommandInputParameter>?>? parameters,

  /// The parameters used by the script.
  final pulumi.Input<List<RunCommandInputParameter>?>? protectedParameters,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// Specifies the user account password on the VM when executing the run command.
  final pulumi.Input<String?>? runAsPassword,

  /// Specifies the user account on the VM when executing the run command.
  final pulumi.Input<String?>? runAsUser,

  /// The name of the VirtualMachineRunCommand
  final pulumi.Input<String?>? runCommandName,

  /// The source of the run command script.
  final pulumi.Input<VirtualMachineRunCommandScriptSource?>? source,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The timeout in seconds to execute the run command.
  final pulumi.Input<int?>? timeoutInSeconds,

  /// Optional. If set to true, any failure in the script will fail the deployment and ProvisioningState will be marked as Failed. If set to false, ProvisioningState would only reflect whether the run command was run or not by the extensions platform, it would not indicate whether script failed in case of script failures. See instance view of run command in case of script failures to see executionMessage, output, error: https://aka.ms/runcommandmanaged#get-execution-status-and-results
  final pulumi.Input<bool?>? treatFailureAsDeploymentFailure,

  /// The name of the VirtualMachineScaleSet
  required final pulumi.Input<String> vmScaleSetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncExecution': ?asyncExecution,
      'errorBlobManagedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            RunCommandManagedIdentity,
            Map<String, dynamic>
          >(errorBlobManagedIdentity, (value) => value.toMap()),
      'errorBlobUri': ?errorBlobUri,
      'instanceId': instanceId,
      'location': ?location,
      'outputBlobManagedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            RunCommandManagedIdentity,
            Map<String, dynamic>
          >(outputBlobManagedIdentity, (value) => value.toMap()),
      'outputBlobUri': ?outputBlobUri,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RunCommandInputParameter>,
            List<Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeList<
                  RunCommandInputParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protectedParameters':
          ?pulumi.Input.mapOptionalInputValue<
            List<RunCommandInputParameter>,
            List<Map<String, dynamic>>
          >(
            protectedParameters,
            (value) =>
                pulumi.Input.encodeList<
                  RunCommandInputParameter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'resourceGroupName': resourceGroupName,
      'runAsPassword': ?runAsPassword,
      'runAsUser': ?runAsUser,
      'runCommandName': ?runCommandName,
      'source':
          ?pulumi.Input.mapOptionalInputValue<
            VirtualMachineRunCommandScriptSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'tags': ?tags,
      'timeoutInSeconds': ?timeoutInSeconds,
      'treatFailureAsDeploymentFailure': ?treatFailureAsDeploymentFailure,
      'vmScaleSetName': vmScaleSetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncExecution: pulumi.decodeOptionalInput(
        map['asyncExecution'],
        pulumi.decodeBool,
      ),
      errorBlobManagedIdentity: pulumi.decodeOptionalObjectInput(
        map['errorBlobManagedIdentity'],
        RunCommandManagedIdentity.fromMap,
      ),
      errorBlobUri: pulumi.decodeOptionalInput(
        map['errorBlobUri'],
        pulumi.decodeString,
      ),
      instanceId: pulumi.decodeInput(map['instanceId'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      outputBlobManagedIdentity: pulumi.decodeOptionalObjectInput(
        map['outputBlobManagedIdentity'],
        RunCommandManagedIdentity.fromMap,
      ),
      outputBlobUri: pulumi.decodeOptionalInput(
        map['outputBlobUri'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectList(value, RunCommandInputParameter.fromMap),
      ),
      protectedParameters: pulumi.decodeOptionalInput(
        map['protectedParameters'],
        (value) =>
            pulumi.decodeObjectList(value, RunCommandInputParameter.fromMap),
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      runAsPassword: pulumi.decodeOptionalInput(
        map['runAsPassword'],
        pulumi.decodeString,
      ),
      runAsUser: pulumi.decodeOptionalInput(
        map['runAsUser'],
        pulumi.decodeString,
      ),
      runCommandName: pulumi.decodeOptionalInput(
        map['runCommandName'],
        pulumi.decodeString,
      ),
      source: pulumi.decodeOptionalObjectInput(
        map['source'],
        VirtualMachineRunCommandScriptSource.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      treatFailureAsDeploymentFailure: pulumi.decodeOptionalInput(
        map['treatFailureAsDeploymentFailure'],
        pulumi.decodeBool,
      ),
      vmScaleSetName: pulumi.decodeInput(
        map['vmScaleSetName'],
        pulumi.decodeString,
      ),
    );
  }
}
