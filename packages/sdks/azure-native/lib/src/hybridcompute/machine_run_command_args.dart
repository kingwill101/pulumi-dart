// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'machine_run_command_script_source.dart';
import 'run_command_input_parameter.dart';
import 'run_command_managed_identity.dart';

/// {@template pulumi_hybridcompute_machine_run_command_args_doc}
/// The set of arguments for MachineRunCommand.
/// {@endtemplate}
/// {@macro pulumi_hybridcompute_machine_run_command_args_doc}
class MachineRunCommandArgs {
  /// Optional. If set to true, provisioning will complete as soon as script starts and will not wait for script to complete.
  final pulumi.Input<bool?>? asyncExecution;

  /// User-assigned managed identity that has access to errorBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  final pulumi.Input<RunCommandManagedIdentity?>? errorBlobManagedIdentity;

  /// Specifies the Azure storage blob where script error stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer errorBlobManagedIdentity parameter.
  final pulumi.Input<String?>? errorBlobUri;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// The name of the hybrid machine.
  final pulumi.Input<String> machineName;

  /// User-assigned managed identity that has access to outputBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  final pulumi.Input<RunCommandManagedIdentity?>? outputBlobManagedIdentity;

  /// Specifies the Azure storage blob where script output stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer outputBlobManagedIdentity parameter.
  final pulumi.Input<String?>? outputBlobUri;

  /// The parameters used by the script.
  final pulumi.Input<List<RunCommandInputParameter>?>? parameters;

  /// The parameters used by the script.
  final pulumi.Input<List<RunCommandInputParameter>?>? protectedParameters;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Specifies the user account password on the machine when executing the run command.
  final pulumi.Input<String?>? runAsPassword;

  /// Specifies the user account on the machine when executing the run command.
  final pulumi.Input<String?>? runAsUser;

  /// The name of the run command.
  final pulumi.Input<String?>? runCommandName;

  /// The source of the run command script.
  final pulumi.Input<MachineRunCommandScriptSource?>? source;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// The timeout in seconds to execute the run command.
  final pulumi.Input<int?>? timeoutInSeconds;

  /// Creates a new [MachineRunCommandArgs].
  /// [asyncExecution] Optional. If set to true, provisioning will complete as soon as script starts and will not wait for script to complete.
  /// [errorBlobManagedIdentity] User-assigned managed identity that has access to errorBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  /// [errorBlobUri] Specifies the Azure storage blob where script error stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer errorBlobManagedIdentity parameter.
  /// [location] The geo-location where the resource lives
  /// [machineName] The name of the hybrid machine.
  /// [outputBlobManagedIdentity] User-assigned managed identity that has access to outputBlobUri storage blob. Use an empty object in case of system-assigned identity. Make sure managed identity has been given access to blob's container with 'Storage Blob Data Contributor' role assignment. In case of user-assigned identity, make sure you add it under VM's identity. For more info on managed identity and Run Command, refer https://aka.ms/ManagedIdentity and https://aka.ms/RunCommandManaged
  /// [outputBlobUri] Specifies the Azure storage blob where script output stream will be uploaded. Use a SAS URI with read, append, create, write access OR use managed identity to provide the VM access to the blob. Refer outputBlobManagedIdentity parameter.
  /// [parameters] The parameters used by the script.
  /// [protectedParameters] The parameters used by the script.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [runAsPassword] Specifies the user account password on the machine when executing the run command.
  /// [runAsUser] Specifies the user account on the machine when executing the run command.
  /// [runCommandName] The name of the run command.
  /// [source] The source of the run command script.
  /// [tags] Resource tags.
  /// [timeoutInSeconds] The timeout in seconds to execute the run command.
  new({
    pulumi.Input<bool?>? asyncExecution,
    this.errorBlobManagedIdentity,
    this.errorBlobUri,
    this.location,
    required this.machineName,
    this.outputBlobManagedIdentity,
    this.outputBlobUri,
    this.parameters,
    this.protectedParameters,
    required this.resourceGroupName,
    this.runAsPassword,
    this.runAsUser,
    this.runCommandName,
    this.source,
    this.tags,
    this.timeoutInSeconds,
  }) : asyncExecution = asyncExecution ?? pulumi.Input.fromValue(false);

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'asyncExecution': ?asyncExecution,
      'errorBlobManagedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            RunCommandManagedIdentity,
            Map<String, dynamic>
          >(errorBlobManagedIdentity, (value) => value.toMap()),
      'errorBlobUri': ?errorBlobUri,
      'location': ?location,
      'machineName': machineName,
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
            MachineRunCommandScriptSource,
            Map<String, dynamic>
          >(source, (value) => value.toMap()),
      'tags': ?tags,
      'timeoutInSeconds': ?timeoutInSeconds,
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      machineName: pulumi.decodeInput(map['machineName'], pulumi.decodeString),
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
        MachineRunCommandScriptSource.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeoutInSeconds: pulumi.decodeOptionalInput(
        map['timeoutInSeconds'],
        pulumi.decodeInt,
      ),
    );
  }
}
