// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_azure_file_storage_key_vault_password.dart';

/// {@template pulumi_datafactory_linked_service_azure_file_storage_linked_service_azure_file_storage_args_doc}
/// The set of arguments for LinkedServiceAzureFileStorage.
/// {@endtemplate}
/// {@macro pulumi_datafactory_linked_service_azure_file_storage_linked_service_azure_file_storage_args_doc}
class const LinkedServiceAzureFileStorageArgs({
  /// A map of additional properties to associate with the Data Factory Linked Service.
  ///
  /// The following supported arguments are specific to Azure File Storage Linked Service:
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Linked Service.
  final pulumi.Input<List<String>?>? annotations,

  /// The connection string.
  required final pulumi.Input<String> connectionString,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Linked Service.
  final pulumi.Input<String?>? description,

  /// The name of the file share.
  final pulumi.Input<String?>? fileShare,

  /// The Host name of the server.
  final pulumi.Input<String?>? host,

  /// The integration runtime reference to associate with the Data Factory Linked Service.
  final pulumi.Input<String?>? integrationRuntimeName,

  /// A `keyVaultPassword` block as defined below. Use this argument to store Azure File Storage password in an existing Key Vault. It needs an existing Key Vault Data Factory Linked Service.
  final pulumi.Input<LinkedServiceAzureFileStorageKeyVaultPassword?>?
  keyVaultPassword,

  /// Specifies the name of the Data Factory Linked Service. Changing this forces a new resource to be created. Must be unique within a data factory. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Linked Service.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The password to log in the server.
  final pulumi.Input<String?>? password,

  /// The user ID to log in the server.
  final pulumi.Input<String?>? userId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'connectionString': connectionString,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'fileShare': ?fileShare,
      'host': ?host,
      'integrationRuntimeName': ?integrationRuntimeName,
      'keyVaultPassword':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceAzureFileStorageKeyVaultPassword,
            Map<String, dynamic>
          >(keyVaultPassword, (value) => value.toMap()),
      'name': ?name,
      'parameters': ?parameters,
      'password': ?password,
      'userId': ?userId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      connectionString: pulumi.decodeInput(
        map['connectionString'],
        pulumi.decodeString,
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fileShare: pulumi.decodeOptionalInput(
        map['fileShare'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeString),
      integrationRuntimeName: pulumi.decodeOptionalInput(
        map['integrationRuntimeName'],
        pulumi.decodeString,
      ),
      keyVaultPassword: pulumi.decodeOptionalObjectInput(
        map['keyVaultPassword'],
        LinkedServiceAzureFileStorageKeyVaultPassword.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      password: pulumi.decodeOptionalInput(
        map['password'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
    );
  }
}
