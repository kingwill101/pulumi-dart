// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_sql_server_key_vault_connection_string.dart';
import 'linked_service_sql_server_key_vault_password.dart';

/// {@template pulumi_datafactory_linked_service_sql_server_linked_service_sql_server_args_doc}
/// The set of arguments for LinkedServiceSqlServer.
/// {@endtemplate}
/// {@macro pulumi_datafactory_linked_service_sql_server_linked_service_sql_server_args_doc}
class const LinkedServiceSqlServerArgs({
  /// A map of additional properties to associate with the Data Factory Linked Service SQL Server.
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Linked Service SQL Server.
  final pulumi.Input<List<String>?>? annotations,

  /// The connection string in which to authenticate with the SQL Server. Exactly one of either `connectionString` or `keyVaultConnectionString` is required.
  final pulumi.Input<String?>? connectionString,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Linked Service SQL Server.
  final pulumi.Input<String?>? description,

  /// The integration runtime reference to associate with the Data Factory Linked Service SQL Server.
  final pulumi.Input<String?>? integrationRuntimeName,

  /// A `keyVaultConnectionString` block as defined below. Use this argument to store SQL Server connection string in an existing Key Vault. It needs an existing Key Vault Data Factory Linked Service. Exactly one of either `connectionString` or `keyVaultConnectionString` is required.
  final pulumi.Input<LinkedServiceSqlServerKeyVaultConnectionString?>?
  keyVaultConnectionString,

  /// A `keyVaultPassword` block as defined below. Use this argument to store SQL Server password in an existing Key Vault. It needs an existing Key Vault Data Factory Linked Service.
  final pulumi.Input<LinkedServiceSqlServerKeyVaultPassword?>? keyVaultPassword,

  /// Specifies the name of the Data Factory Linked Service SQL Server. Changing this forces a new resource to be created. Must be unique within a data factory. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Linked Service SQL Server.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The on-premises Windows authentication user name.
  final pulumi.Input<String?>? userName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'connectionString': ?connectionString,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'integrationRuntimeName': ?integrationRuntimeName,
      'keyVaultConnectionString':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceSqlServerKeyVaultConnectionString,
            Map<String, dynamic>
          >(keyVaultConnectionString, (value) => value.toMap()),
      'keyVaultPassword':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceSqlServerKeyVaultPassword,
            Map<String, dynamic>
          >(keyVaultPassword, (value) => value.toMap()),
      'name': ?name,
      'parameters': ?parameters,
      'userName': ?userName,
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
      connectionString: pulumi.decodeOptionalInput(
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
      integrationRuntimeName: pulumi.decodeOptionalInput(
        map['integrationRuntimeName'],
        pulumi.decodeString,
      ),
      keyVaultConnectionString: pulumi.decodeOptionalObjectInput(
        map['keyVaultConnectionString'],
        LinkedServiceSqlServerKeyVaultConnectionString.fromMap,
      ),
      keyVaultPassword: pulumi.decodeOptionalObjectInput(
        map['keyVaultPassword'],
        LinkedServiceSqlServerKeyVaultPassword.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      userName: pulumi.decodeOptionalInput(
        map['userName'],
        pulumi.decodeString,
      ),
    );
  }
}
