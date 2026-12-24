// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_azure_databricks_instance_pool.dart';
import 'linked_service_azure_databricks_key_vault_password.dart';
import 'linked_service_azure_databricks_new_cluster_config.dart';

/// {@template pulumi_datafactory_linked_service_azure_databricks_linked_service_azure_databricks_args_doc}
/// The set of arguments for LinkedServiceAzureDatabricks.
/// {@endtemplate}
/// {@macro pulumi_datafactory_linked_service_azure_databricks_linked_service_azure_databricks_args_doc}
class const LinkedServiceAzureDatabricksArgs({
  /// Authenticate to ADB via an access token.
  final pulumi.Input<String?>? accessToken,

  /// The domain URL of the databricks instance.
  required final pulumi.Input<String> adbDomain,

  /// A map of additional properties to associate with the Data Factory Linked Service.
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Linked Service.
  final pulumi.Input<List<String>?>? annotations,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Linked Service.
  final pulumi.Input<String?>? description,

  /// The clusterId of an existing cluster within the linked ADB instance.
  final pulumi.Input<String?>? existingClusterId,

  /// Leverages an instance pool within the linked ADB instance as one `instancePool` block defined below.
  final pulumi.Input<LinkedServiceAzureDatabricksInstancePool?>? instancePool,

  /// The integration runtime reference to associate with the Data Factory Linked Service.
  final pulumi.Input<String?>? integrationRuntimeName,

  /// Authenticate to ADB via Azure Key Vault Linked Service as defined in the `keyVaultPassword` block below.
  final pulumi.Input<LinkedServiceAzureDatabricksKeyVaultPassword?>?
  keyVaultPassword,
  final pulumi.Input<String?>? msiWorkSpaceResourceId,

  /// Authenticate to ADB via managed service identity.
  final pulumi.Input<String?>? msiWorkspaceId,

  /// Specifies the name of the Data Factory Linked Service. Changing this forces a new resource to be created. Must be unique within a data factory. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// Creates new clusters within the linked ADB instance as defined in the `newClusterConfig` block below.
  final pulumi.Input<LinkedServiceAzureDatabricksNewClusterConfig?>?
  newClusterConfig,

  /// A map of parameters to associate with the Data Factory Linked Service.
  final pulumi.Input<Map<String, String>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accessToken': ?accessToken,
      'adbDomain': adbDomain,
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'existingClusterId': ?existingClusterId,
      'instancePool':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceAzureDatabricksInstancePool,
            Map<String, dynamic>
          >(instancePool, (value) => value.toMap()),
      'integrationRuntimeName': ?integrationRuntimeName,
      'keyVaultPassword':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceAzureDatabricksKeyVaultPassword,
            Map<String, dynamic>
          >(keyVaultPassword, (value) => value.toMap()),
      'msiWorkSpaceResourceId': ?msiWorkSpaceResourceId,
      'msiWorkspaceId': ?msiWorkspaceId,
      'name': ?name,
      'newClusterConfig':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceAzureDatabricksNewClusterConfig,
            Map<String, dynamic>
          >(newClusterConfig, (value) => value.toMap()),
      'parameters': ?parameters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accessToken: pulumi.decodeOptionalInput(
        map['accessToken'],
        pulumi.decodeString,
      ),
      adbDomain: pulumi.decodeInput(map['adbDomain'], pulumi.decodeString),
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      existingClusterId: pulumi.decodeOptionalInput(
        map['existingClusterId'],
        pulumi.decodeString,
      ),
      instancePool: pulumi.decodeOptionalObjectInput(
        map['instancePool'],
        LinkedServiceAzureDatabricksInstancePool.fromMap,
      ),
      integrationRuntimeName: pulumi.decodeOptionalInput(
        map['integrationRuntimeName'],
        pulumi.decodeString,
      ),
      keyVaultPassword: pulumi.decodeOptionalObjectInput(
        map['keyVaultPassword'],
        LinkedServiceAzureDatabricksKeyVaultPassword.fromMap,
      ),
      msiWorkSpaceResourceId: pulumi.decodeOptionalInput(
        map['msiWorkSpaceResourceId'],
        pulumi.decodeString,
      ),
      msiWorkspaceId: pulumi.decodeOptionalInput(
        map['msiWorkspaceId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      newClusterConfig: pulumi.decodeOptionalObjectInput(
        map['newClusterConfig'],
        LinkedServiceAzureDatabricksNewClusterConfig.fromMap,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
