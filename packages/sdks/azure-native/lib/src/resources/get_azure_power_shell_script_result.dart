// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'container_configuration_response.dart';
import 'environment_variable_response.dart';
import 'managed_service_identity_response.dart';
import 'script_status_response.dart';
import 'storage_account_configuration_response.dart';
import 'system_data_response.dart';

/// Result data returned by getAzurePowerShellScript.
class GetAzurePowerShellScriptResult {
  /// Command line arguments to pass to the script. Arguments are separated by spaces. ex: -Name blue* -Location 'West US 2'
  final String? arguments;

  /// Azure PowerShell module version to be used.
  final String? azPowerShellVersion;

  /// The Azure API version of the resource.
  final String? azureApiVersion;

  /// The clean up preference when the script execution gets in a terminal state. Default setting is 'Always'.
  final String? cleanupPreference;

  /// Container settings.
  final ContainerConfigurationResponse? containerSettings;

  /// The environment variables to pass over to the script.
  final List<EnvironmentVariableResponse>? environmentVariables;

  /// Gets or sets how the deployment script should be forced to execute even if the script resource has not changed. Can be current time stamp or a GUID.
  final String? forceUpdateTag;

  /// Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  final String? id;

  /// Optional property. Managed identity to be used for this deployment script. Currently, only user-assigned MSI is supported.
  final ManagedServiceIdentityResponse? identity;

  /// Type of the script.
  /// Expected value is 'AzurePowerShell'.
  final String? kind;

  /// The geo-location where the resource lives
  final String? location;

  /// The name of the resource
  final String? name;

  /// List of script outputs.
  final dynamic outputs;

  /// Uri for the script. This is the entry point for the external script.
  final String? primaryScriptUri;

  /// State of the script execution. This only appears in the response.
  final String? provisioningState;

  /// Interval for which the service retains the script resource after it reaches a terminal state. Resource will be deleted when this duration expires. Duration is based on ISO 8601 pattern (for example P1D means one day).
  final String? retentionInterval;

  /// Script body.
  final String? scriptContent;

  /// Contains the results of script execution.
  final ScriptStatusResponse? status;

  /// Storage Account settings.
  final StorageAccountConfigurationResponse? storageAccountSettings;

  /// Supporting files for the external script.
  final List<String>? supportingScriptUris;

  /// Azure Resource Manager metadata containing createdBy and modifiedBy information.
  final SystemDataResponse? systemData;

  /// Resource tags.
  final Map<String, String>? tags;

  /// Maximum allowed script execution time specified in ISO 8601 format. Default value is P1D
  final String? timeout;

  /// The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  final String? type;

  /// Creates a new [GetAzurePowerShellScriptResult].
  /// [arguments] Command line arguments to pass to the script. Arguments are separated by spaces. ex: -Name blue* -Location 'West US 2'
  /// [azPowerShellVersion] Azure PowerShell module version to be used.
  /// [azureApiVersion] The Azure API version of the resource.
  /// [cleanupPreference] The clean up preference when the script execution gets in a terminal state. Default setting is 'Always'.
  /// [containerSettings] Container settings.
  /// [environmentVariables] The environment variables to pass over to the script.
  /// [forceUpdateTag] Gets or sets how the deployment script should be forced to execute even if the script resource has not changed. Can be current time stamp or a GUID.
  /// [id] Fully qualified resource ID for the resource. Ex - /subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/{resourceProviderNamespace}/{resourceType}/{resourceName}
  /// [identity] Optional property. Managed identity to be used for this deployment script. Currently, only user-assigned MSI is supported.
  /// [kind] Type of the script.
  /// [location] The geo-location where the resource lives
  /// [name] The name of the resource
  /// [outputs] List of script outputs.
  /// [primaryScriptUri] Uri for the script. This is the entry point for the external script.
  /// [provisioningState] State of the script execution. This only appears in the response.
  /// [retentionInterval] Interval for which the service retains the script resource after it reaches a terminal state. Resource will be deleted when this duration expires. Duration is based on ISO 8601 pattern (for example P1D means one day).
  /// [scriptContent] Script body.
  /// [status] Contains the results of script execution.
  /// [storageAccountSettings] Storage Account settings.
  /// [supportingScriptUris] Supporting files for the external script.
  /// [systemData] Azure Resource Manager metadata containing createdBy and modifiedBy information.
  /// [tags] Resource tags.
  /// [timeout] Maximum allowed script execution time specified in ISO 8601 format. Default value is P1D
  /// [type] The type of the resource. E.g. "Microsoft.Compute/virtualMachines" or "Microsoft.Storage/storageAccounts"
  new({
    this.arguments,
    this.azPowerShellVersion,
    this.azureApiVersion,
    String? cleanupPreference,
    this.containerSettings,
    this.environmentVariables,
    this.forceUpdateTag,
    this.id,
    this.identity,
    this.kind,
    this.location,
    this.name,
    this.outputs,
    this.primaryScriptUri,
    this.provisioningState,
    this.retentionInterval,
    this.scriptContent,
    this.status,
    this.storageAccountSettings,
    this.supportingScriptUris,
    this.systemData,
    this.tags,
    String? timeout,
    this.type,
  }) : cleanupPreference = cleanupPreference ?? 'Always',
       timeout = timeout ?? 'P1D';

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arguments': ?arguments,
      'azPowerShellVersion': ?azPowerShellVersion,
      'azureApiVersion': ?azureApiVersion,
      'cleanupPreference': ?cleanupPreference,
      'containerSettings': ?containerSettings?.toMap(),
      'environmentVariables': ?switch (environmentVariables) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            EnvironmentVariableResponse,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'forceUpdateTag': ?forceUpdateTag,
      'id': ?id,
      'identity': ?identity?.toMap(),
      'kind': ?kind,
      'location': ?location,
      'name': ?name,
      'outputs': ?outputs,
      'primaryScriptUri': ?primaryScriptUri,
      'provisioningState': ?provisioningState,
      'retentionInterval': ?retentionInterval,
      'scriptContent': ?scriptContent,
      'status': ?status?.toMap(),
      'storageAccountSettings': ?storageAccountSettings?.toMap(),
      'supportingScriptUris': ?supportingScriptUris,
      'systemData': ?systemData?.toMap(),
      'tags': ?tags,
      'timeout': ?timeout,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arguments: pulumi.decodeOptional(map['arguments'], pulumi.decodeString),
      azPowerShellVersion: pulumi.decodeOptional(
        map['azPowerShellVersion'],
        pulumi.decodeString,
      ),
      azureApiVersion: pulumi.decodeOptional(
        map['azureApiVersion'],
        pulumi.decodeString,
      ),
      cleanupPreference: pulumi.decodeOptional(
        map['cleanupPreference'],
        pulumi.decodeString,
      ),
      containerSettings: pulumi.decodeNullableObject(
        map['containerSettings'],
        ContainerConfigurationResponse.fromMap,
      ),
      environmentVariables: pulumi.decodeOptional(
        map['environmentVariables'],
        (value) =>
            pulumi.decodeObjectList(value, EnvironmentVariableResponse.fromMap),
      ),
      forceUpdateTag: pulumi.decodeOptional(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identity: pulumi.decodeNullableObject(
        map['identity'],
        ManagedServiceIdentityResponse.fromMap,
      ),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      outputs: pulumi.decodeOptional(map['outputs'], (value) => value),
      primaryScriptUri: pulumi.decodeOptional(
        map['primaryScriptUri'],
        pulumi.decodeString,
      ),
      provisioningState: pulumi.decodeOptional(
        map['provisioningState'],
        pulumi.decodeString,
      ),
      retentionInterval: pulumi.decodeOptional(
        map['retentionInterval'],
        pulumi.decodeString,
      ),
      scriptContent: pulumi.decodeOptional(
        map['scriptContent'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeNullableObject(
        map['status'],
        ScriptStatusResponse.fromMap,
      ),
      storageAccountSettings: pulumi.decodeNullableObject(
        map['storageAccountSettings'],
        StorageAccountConfigurationResponse.fromMap,
      ),
      supportingScriptUris: pulumi.decodeOptional(
        map['supportingScriptUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      systemData: pulumi.decodeNullableObject(
        map['systemData'],
        SystemDataResponse.fromMap,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeout: pulumi.decodeOptional(map['timeout'], pulumi.decodeString),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
    );
  }
}
