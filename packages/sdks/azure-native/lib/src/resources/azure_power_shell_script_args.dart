// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_configuration.dart';
import 'environment_variable.dart';
import 'managed_service_identity.dart';
import 'storage_account_configuration.dart';

/// {@template pulumi_resources_azure_power_shell_script_args_doc}
/// The set of arguments for AzurePowerShellScript.
/// {@endtemplate}
/// {@macro pulumi_resources_azure_power_shell_script_args_doc}
class AzurePowerShellScriptArgs {
  /// Command line arguments to pass to the script. Arguments are separated by spaces. ex: -Name blue* -Location 'West US 2'
  final pulumi.Input<String?>? arguments;

  /// Azure PowerShell module version to be used.
  final pulumi.Input<String> azPowerShellVersion;

  /// The clean up preference when the script execution gets in a terminal state. Default setting is 'Always'.
  final pulumi.Input<dynamic>? cleanupPreference;

  /// Container settings.
  final pulumi.Input<ContainerConfiguration?>? containerSettings;

  /// The environment variables to pass over to the script.
  final pulumi.Input<List<EnvironmentVariable>?>? environmentVariables;

  /// Gets or sets how the deployment script should be forced to execute even if the script resource has not changed. Can be current time stamp or a GUID.
  final pulumi.Input<String?>? forceUpdateTag;

  /// Optional property. Managed identity to be used for this deployment script. Currently, only user-assigned MSI is supported.
  final pulumi.Input<ManagedServiceIdentity?>? identity;

  /// Type of the script.
  /// Expected value is 'AzurePowerShell'.
  final pulumi.Input<String> kind;

  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location;

  /// Uri for the script. This is the entry point for the external script.
  final pulumi.Input<String?>? primaryScriptUri;

  /// The name of the resource group. The name is case insensitive.
  final pulumi.Input<String> resourceGroupName;

  /// Interval for which the service retains the script resource after it reaches a terminal state. Resource will be deleted when this duration expires. Duration is based on ISO 8601 pattern (for example P1D means one day).
  final pulumi.Input<String> retentionInterval;

  /// Script body.
  final pulumi.Input<String?>? scriptContent;

  /// Name of the deployment script.
  final pulumi.Input<String?>? scriptName;

  /// Storage Account settings.
  final pulumi.Input<StorageAccountConfiguration?>? storageAccountSettings;

  /// Supporting files for the external script.
  final pulumi.Input<List<String>?>? supportingScriptUris;

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags;

  /// Maximum allowed script execution time specified in ISO 8601 format. Default value is P1D
  final pulumi.Input<String?>? timeout;

  /// Creates a new [AzurePowerShellScriptArgs].
  /// [arguments] Command line arguments to pass to the script. Arguments are separated by spaces. ex: -Name blue* -Location 'West US 2'
  /// [azPowerShellVersion] Azure PowerShell module version to be used.
  /// [cleanupPreference] The clean up preference when the script execution gets in a terminal state. Default setting is 'Always'.
  /// [containerSettings] Container settings.
  /// [environmentVariables] The environment variables to pass over to the script.
  /// [forceUpdateTag] Gets or sets how the deployment script should be forced to execute even if the script resource has not changed. Can be current time stamp or a GUID.
  /// [identity] Optional property. Managed identity to be used for this deployment script. Currently, only user-assigned MSI is supported.
  /// [kind] Type of the script.
  /// [location] The geo-location where the resource lives
  /// [primaryScriptUri] Uri for the script. This is the entry point for the external script.
  /// [resourceGroupName] The name of the resource group. The name is case insensitive.
  /// [retentionInterval] Interval for which the service retains the script resource after it reaches a terminal state. Resource will be deleted when this duration expires. Duration is based on ISO 8601 pattern (for example P1D means one day).
  /// [scriptContent] Script body.
  /// [scriptName] Name of the deployment script.
  /// [storageAccountSettings] Storage Account settings.
  /// [supportingScriptUris] Supporting files for the external script.
  /// [tags] Resource tags.
  /// [timeout] Maximum allowed script execution time specified in ISO 8601 format. Default value is P1D
  new({
    this.arguments,
    required this.azPowerShellVersion,
    pulumi.Input<dynamic>? cleanupPreference,
    this.containerSettings,
    this.environmentVariables,
    this.forceUpdateTag,
    this.identity,
    required this.kind,
    this.location,
    this.primaryScriptUri,
    required this.resourceGroupName,
    required this.retentionInterval,
    this.scriptContent,
    this.scriptName,
    this.storageAccountSettings,
    this.supportingScriptUris,
    this.tags,
    pulumi.Input<String?>? timeout,
  }) : cleanupPreference =
           cleanupPreference ?? pulumi.Input.fromValue('Always'),
       timeout = timeout ?? pulumi.Input.fromValue('P1D');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'azPowerShellVersion': azPowerShellVersion,
      'cleanupPreference': ?cleanupPreference,
      'containerSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ContainerConfiguration,
            Map<String, dynamic>
          >(containerSettings, (value) => value.toMap()),
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnvironmentVariable>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  EnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'forceUpdateTag': ?forceUpdateTag,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedServiceIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'kind': kind,
      'location': ?location,
      'primaryScriptUri': ?primaryScriptUri,
      'resourceGroupName': resourceGroupName,
      'retentionInterval': retentionInterval,
      'scriptContent': ?scriptContent,
      'scriptName': ?scriptName,
      'storageAccountSettings':
          ?pulumi.Input.mapOptionalInputValue<
            StorageAccountConfiguration,
            Map<String, dynamic>
          >(storageAccountSettings, (value) => value.toMap()),
      'supportingScriptUris': ?supportingScriptUris,
      'tags': ?tags,
      'timeout': ?timeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptionalInput(
        map['arguments'],
        pulumi.decodeString,
      ),
      azPowerShellVersion: pulumi.decodeInput(
        map['azPowerShellVersion'],
        pulumi.decodeString,
      ),
      cleanupPreference: pulumi.decodeOptionalInput(
        map['cleanupPreference'],
        (value) => value,
      ),
      containerSettings: pulumi.decodeOptionalObjectInput(
        map['containerSettings'],
        ContainerConfiguration.fromMap,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeObjectList(value, EnvironmentVariable.fromMap),
      ),
      forceUpdateTag: pulumi.decodeOptionalInput(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ManagedServiceIdentity.fromMap,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      primaryScriptUri: pulumi.decodeOptionalInput(
        map['primaryScriptUri'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionInterval: pulumi.decodeInput(
        map['retentionInterval'],
        pulumi.decodeString,
      ),
      scriptContent: pulumi.decodeOptionalInput(
        map['scriptContent'],
        pulumi.decodeString,
      ),
      scriptName: pulumi.decodeOptionalInput(
        map['scriptName'],
        pulumi.decodeString,
      ),
      storageAccountSettings: pulumi.decodeOptionalObjectInput(
        map['storageAccountSettings'],
        StorageAccountConfiguration.fromMap,
      ),
      supportingScriptUris: pulumi.decodeOptionalInput(
        map['supportingScriptUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptionalInput(map['timeout'], pulumi.decodeString),
    );
  }
}
