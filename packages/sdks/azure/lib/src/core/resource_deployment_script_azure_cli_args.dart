// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'resource_deployment_script_azure_cli_container.dart';
import 'resource_deployment_script_azure_cli_environment_variable.dart';
import 'resource_deployment_script_azure_cli_identity.dart';
import 'resource_deployment_script_azure_cli_storage_account.dart';

/// {@template pulumi_core_resource_deployment_script_azure_cli_resource_deployment_script_azure_cli_args_doc}
/// The set of arguments for ResourceDeploymentScriptAzureCli.
/// {@endtemplate}
/// {@macro pulumi_core_resource_deployment_script_azure_cli_resource_deployment_script_azure_cli_args_doc}
class const ResourceDeploymentScriptAzureCliArgs({
  /// Specifies the cleanup preference when the script execution gets in a terminal state. Possible values are `Always`, `OnExpiration`, `OnSuccess`. Defaults to `Always`. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<String?>? cleanupPreference,

  /// Command line arguments to pass to the script. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<String?>? commandLine,

  /// A `container` block as defined below. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<ResourceDeploymentScriptAzureCliContainer?>? container,

  /// An `environmentVariable` block as defined below. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<
    List<ResourceDeploymentScriptAzureCliEnvironmentVariable>?
  >?
  environmentVariables,

  /// Gets or sets how the deployment script should be forced to execute even if the script resource has not changed. Can be current time stamp or a GUID. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<String?>? forceUpdateTag,

  /// An `identity` block as defined below. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<ResourceDeploymentScriptAzureCliIdentity?>? identity,

  /// Specifies the Azure Region where the Resource Deployment Script should exist. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<String?>? location,

  /// Specifies the name which should be used for this Resource Deployment Script. The name length must be from 1 to 260 characters. The name can only contain alphanumeric, underscore, parentheses, hyphen and period, and it cannot end with a period. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<String?>? name,

  /// Uri for the script. This is the entry point for the external script. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<String?>? primaryScriptUri,

  /// Specifies the name of the Resource Group where the Resource Deployment Script should exist. Changing this forces a new Resource Deployment Script to be created.
  required final pulumi.Input<String> resourceGroupName,

  /// Interval for which the service retains the script resource after it reaches a terminal state. Resource will be deleted when this duration expires. The time duration should be between `1` hour and `26` hours (inclusive) and should be specified in ISO 8601 format. Changing this forces a new Resource Deployment Script to be created.
  required final pulumi.Input<String> retentionInterval,

  /// Script body. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<String?>? scriptContent,

  /// A `storageAccount` block as defined below. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<ResourceDeploymentScriptAzureCliStorageAccount?>?
  storageAccount,

  /// Supporting files for the external script. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<List<String>?>? supportingScriptUris,

  /// A mapping of tags which should be assigned to the Resource Deployment Script.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Maximum allowed script execution time specified in ISO 8601 format. Needs to be greater than 0 and smaller than 1 day. Defaults to `P1D`. Changing this forces a new Resource Deployment Script to be created.
  final pulumi.Input<String?>? timeout,

  /// Specifies the version of the Azure CLI that should be used in the format `X.Y.Z` (e.g. `2.30.0`). A canonical list of versions [is available from the Microsoft Container Registry API](https://mcr.microsoft.com/v2/azure-cli/tags/list). Changing this forces a new Resource Deployment Script to be created.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cleanupPreference': ?cleanupPreference,
      'commandLine': ?commandLine,
      'container':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceDeploymentScriptAzureCliContainer,
            Map<String, dynamic>
          >(container, (value) => value.toMap()),
      'environmentVariables':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceDeploymentScriptAzureCliEnvironmentVariable>,
            List<Map<String, dynamic>>
          >(
            environmentVariables,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceDeploymentScriptAzureCliEnvironmentVariable,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'forceUpdateTag': ?forceUpdateTag,
      'identity':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceDeploymentScriptAzureCliIdentity,
            Map<String, dynamic>
          >(identity, (value) => value.toMap()),
      'location': ?location,
      'name': ?name,
      'primaryScriptUri': ?primaryScriptUri,
      'resourceGroupName': resourceGroupName,
      'retentionInterval': retentionInterval,
      'scriptContent': ?scriptContent,
      'storageAccount':
          ?pulumi.Input.mapOptionalInputValue<
            ResourceDeploymentScriptAzureCliStorageAccount,
            Map<String, dynamic>
          >(storageAccount, (value) => value.toMap()),
      'supportingScriptUris': ?supportingScriptUris,
      'tags': ?tags,
      'timeout': ?timeout,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cleanupPreference: pulumi.decodeOptionalInput(
        map['cleanupPreference'],
        pulumi.decodeString,
      ),
      commandLine: pulumi.decodeOptionalInput(
        map['commandLine'],
        pulumi.decodeString,
      ),
      container: pulumi.decodeOptionalObjectInput(
        map['container'],
        ResourceDeploymentScriptAzureCliContainer.fromMap,
      ),
      environmentVariables: pulumi.decodeOptionalInput(
        map['environmentVariables'],
        (value) => pulumi.decodeObjectList(
          value,
          ResourceDeploymentScriptAzureCliEnvironmentVariable.fromMap,
        ),
      ),
      forceUpdateTag: pulumi.decodeOptionalInput(
        map['forceUpdateTag'],
        pulumi.decodeString,
      ),
      identity: pulumi.decodeOptionalObjectInput(
        map['identity'],
        ResourceDeploymentScriptAzureCliIdentity.fromMap,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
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
      storageAccount: pulumi.decodeOptionalObjectInput(
        map['storageAccount'],
        ResourceDeploymentScriptAzureCliStorageAccount.fromMap,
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
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
