// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'run_command_input_parameter_response.dart';
import 'run_command_managed_identity_response.dart';
import 'system_data_response.dart';
import 'virtual_machine_run_command_instance_view_response.dart';
import 'virtual_machine_run_command_script_source_response.dart';

/// Result data returned by getVirtualMachineRunCommandByVirtualMachine.
class const GetVirtualMachineRunCommandByVirtualMachineResult({
  /// Optional. If set to true, provisioning will complete as soon as the script starts and will not wait for script to complete.
  final bool? asyncExecution,

  /// The Azure API version of the resource.
  final String? azureApiVersion,

  /// User-assigned managed identity that has access to errorBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  final RunCommandManagedIdentityResponse? errorBlobManagedIdentity,

  /// Specifies the Azure storage blob where script error stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer errorBlobManagedIdentity parameter.
  final String? errorBlobUri,

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id,

  /// The virtual machine run command instance view.
  final VirtualMachineRunCommandInstanceViewResponse? instanceView,

  /// The geo-location where the resource lives
  final String? location,

  /// The name of the resource
  final String? name,

  /// User-assigned managed identity that has access to outputBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  final RunCommandManagedIdentityResponse? outputBlobManagedIdentity,

  /// Specifies the Azure storage blob where script output stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer outputBlobManagedIdentity parameter.
  final String? outputBlobUri,

  /// The parameters used by the script.
  final List<RunCommandInputParameterResponse>? parameters,

  /// The parameters used by the script.
  final List<RunCommandInputParameterResponse>? protectedParameters,

  /// The provisioning state, which only appears in the response. If treatFailureAsDeploymentFailure set to true, any failure in the script will fail the deployment and ProvisioningState will be marked as Failed. If treatFailureAsDeploymentFailure set to false, ProvisioningState would only reflect whether the run command was run or not by the extensions platform, it would not indicate whether script failed in case of script failures. See instance view of run command in case of script failures to see executionMessage, output, error: https://aka.ms/runcommandmanaged#get-execution-status-and-results
  final String? provisioningState,

  /// Specifies the user account password on the VM when executing the run command.
  final String? runAsPassword,

  /// Specifies the user account on the VM when executing the run command.
  final String? runAsUser,

  /// The source of the run command script.
  final VirtualMachineRunCommandScriptSourceResponse? source,

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData,

  /// Resource tags.
  final Map<String, String>? tags,

  /// The timeout in seconds to execute the run command.
  final int? timeoutInSeconds,

  /// Optional. If set to true, any failure in the script will fail the deployment and ProvisioningState will be marked as Failed. If set to false, ProvisioningState would only reflect whether the run command was run or not by the extensions platform, it would not indicate whether script failed in case of script failures. See instance view of run command in case of script failures to see executionMessage, output, error: https://aka.ms/runcommandmanaged#get-execution-status-and-results
  final bool? treatFailureAsDeploymentFailure,

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncExecution': ?asyncExecution,
      'azureApiVersion': ?azureApiVersion,
      'errorBlobManagedIdentity': ?errorBlobManagedIdentity?.toMap(),
      'errorBlobUri': ?errorBlobUri,
      'id': ?id,
      'instanceView': ?instanceView?.toMap(),
      'location': ?location,
      'name': ?name,
      'outputBlobManagedIdentity': ?outputBlobManagedIdentity?.toMap(),
      'outputBlobUri': ?outputBlobUri,
      'parameters': ?switch (parameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RunCommandInputParameterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'protectedParameters': ?switch (protectedParameters) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            RunCommandInputParameterResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'provisioningState': ?provisioningState,
      'runAsPassword': ?runAsPassword,
      'runAsUser': ?runAsUser,
      'source': ?source?.toMap(),
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeoutInSeconds': ?timeoutInSeconds,
      'treatFailureAsDeploymentFailure': ?treatFailureAsDeploymentFailure,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      asyncExecution: pulumi.decodeOptional(
        map['asyncExecution'],
        pulumi.decodeBool,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      errorBlobManagedIdentity: pulumi.decodeNullableObject(
        map['errorBlobManagedIdentity'],
        RunCommandManagedIdentityResponse.fromMap,
      ),
      errorBlobUri: pulumi.decodeOptional(
        map['errorBlobUri'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instanceView: pulumi.decodeNullableObject(
        map['instanceView'],
        VirtualMachineRunCommandInstanceViewResponse.fromMap,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputBlobManagedIdentity: pulumi.decodeNullableObject(
        map['outputBlobManagedIdentity'],
        RunCommandManagedIdentityResponse.fromMap,
      ),
      outputBlobUri: pulumi.decodeOptional(
        map['outputBlobUri'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptional(
        map['parameters'],
        (value) => pulumi.decodeObjectList(
          value,
          RunCommandInputParameterResponse.fromMap,
        ),
      ),
      protectedParameters: pulumi.decodeOptional(
        map['protectedParameters'],
        (value) => pulumi.decodeObjectList(
          value,
          RunCommandInputParameterResponse.fromMap,
        ),
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      runAsPassword: pulumi.decodeOptional(
        map['runAsPassword'],
        pulumi.decodeString,
      ),
      runAsUser: pulumi.decodeOptional(map['runAsUser'], pulumi.decodeString),
      source: pulumi.decodeNullableObject(
        map['source'],
        VirtualMachineRunCommandScriptSourceResponse.fromMap,
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeoutInSeconds: pulumi.decodeOptional(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
      treatFailureAsDeploymentFailure: pulumi.decodeOptional(
        map['treatFailureAsDeploymentFailure'],
        pulumi.decodeBool,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
