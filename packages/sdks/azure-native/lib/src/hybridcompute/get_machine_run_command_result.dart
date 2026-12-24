// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_run_command_instance_view_response.dart';
import 'machine_run_command_script_source_response.dart';
import 'run_command_input_parameter_response.dart';
import 'run_command_managed_identity_response.dart';
import 'system_data_response.dart';

/// Result data returned by getMachineRunCommand.
class GetMachineRunCommandResult {
  /// Optional. If set to true, provisioning will complete as soon as script starts and will not wait for script to complete.
  final bool? asyncExecution;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// User-assigned managed identity that has access to errorBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  final RunCommandManagedIdentityResponse? errorBlobManagedIdentity;

  /// Specifies the Azure storage blob where script error stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer errorBlobManagedIdentity parameter.
  final String? errorBlobUri;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// The machine run command instance view.
  final MachineRunCommandInstanceViewResponse? instanceView;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// User-assigned managed identity that has access to outputBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  final RunCommandManagedIdentityResponse? outputBlobManagedIdentity;

  /// Specifies the Azure storage blob where script output stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer outputBlobManagedIdentity parameter.
  final String? outputBlobUri;

  /// The parameters used by the script.
  final List<RunCommandInputParameterResponse>? parameters;

  /// The parameters used by the script.
  final List<RunCommandInputParameterResponse>? protectedParameters;

  /// The provisioning state, which only appears in the response.
  final String? provisioningState;

  /// Specifies the user account password on the machine when executing the run command.
  final String? runAsPassword;

  /// Specifies the user account on the machine when executing the run command.
  final String? runAsUser;

  /// The source of the run command script.
  final MachineRunCommandScriptSourceResponse? source;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// The timeout in seconds to execute the run command.
  final int? timeoutInSeconds;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetMachineRunCommandResult].
  /// [asyncExecution] Optional. If set to true, provisioning will complete as soon as script starts and will not wait for script to complete.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [errorBlobManagedIdentity] User-assigned managed identity that has access to errorBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  /// [errorBlobUri] Specifies the Azure storage blob where script error stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer errorBlobManagedIdentity parameter.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [instanceView] The machine run command instance view.
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [outputBlobManagedIdentity] User-assigned managed identity that has access to outputBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  /// [outputBlobUri] Specifies the Azure storage blob where script output stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer outputBlobManagedIdentity parameter.
  /// [parameters] The parameters used by the script.
  /// [protectedParameters] The parameters used by the script.
  /// [provisioningState] The provisioning state, which only appears in the response.
  /// [runAsPassword] Specifies the user account password on the machine when executing the run command.
  /// [runAsUser] Specifies the user account on the machine when executing the run command.
  /// [source] The source of the run command script.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [timeoutInSeconds] The timeout in seconds to execute the run command.
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    bool? asyncExecution,
    this.azureApiVersion,
    this.errorBlobManagedIdentity,
    this.errorBlobUri,
    this.id,
    this.instanceView,
    this.location,
    this.name,
    this.outputBlobManagedIdentity,
    this.outputBlobUri,
    this.parameters,
    this.protectedParameters,
    this.provisioningState,
    this.runAsPassword,
    this.runAsUser,
    this.source,
    this.systemData,
    this.tags,
    this.timeoutInSeconds,
    this.type,
  }) : asyncExecution = asyncExecution ?? false;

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
        MachineRunCommandInstanceViewResponse.fromMap,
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
        MachineRunCommandScriptSourceResponse.fromMap,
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
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
