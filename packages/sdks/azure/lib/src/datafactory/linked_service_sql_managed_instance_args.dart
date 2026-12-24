// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_sql_managed_instance_key_vault_connection_string.dart';
import 'linked_service_sql_managed_instance_key_vault_password.dart';

/// {@template pulumi_datafactory_linked_service_sql_managed_instance_linked_service_sql_managed_instance_args_doc}
/// The set of arguments for LinkedServiceSqlManagedInstance.
/// {@endtemplate}
/// {@macro pulumi_datafactory_linked_service_sql_managed_instance_linked_service_sql_managed_instance_args_doc}
class const LinkedServiceSqlManagedInstanceArgs({
  /// List of tags that can be used for describing the Data Factory Linked Service SQL Managed Instance.
  final pulumi.Input<List<String>?>? annotations,

  /// The connection string in which to authenticate with the SQL Managed Instance. Exactly one of either `connectionString` or `keyVaultConnectionString` is required.
  ///
  /// &gt; **Note:** When using service principal authentication, the connection string must not contain authentication values like `User Id`.
  final pulumi.Input<String?>? connectionString,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource to be created.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Linked Service SQL Managed Instance.
  final pulumi.Input<String?>? description,

  /// The integration runtime reference to associate with the Data Factory Linked Service SQL Managed Instance.
  final pulumi.Input<String?>? integrationRuntimeName,

  /// A `keyVaultConnectionString` block as defined below. Use this argument to store SQL Managed Instance connection string in an existing Key Vault. It needs an existing Key Vault Data Factory Linked Service. Exactly one of either `connectionString` or `keyVaultConnectionString` is required.
  final pulumi.Input<LinkedServiceSqlManagedInstanceKeyVaultConnectionString?>?
  keyVaultConnectionString,

  /// A `keyVaultPassword` block as defined below. Use this argument to store SQL Managed Instance password in an existing Key Vault. It needs an existing Key Vault Data Factory Linked Service.
  final pulumi.Input<LinkedServiceSqlManagedInstanceKeyVaultPassword?>?
  keyVaultPassword,

  /// Specifies the name of the Data Factory Linked Service SQL Managed Instance. Changing this forces a new resource to be created. Must be unique within a data factory. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Linked Service SQL Managed Instance.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The service principal id in which to authenticate against the Azure SQL Managed Instance.
  final pulumi.Input<String?>? servicePrincipalId,

  /// The service principal key in which to authenticate against the Azure SQL Managed Instance.
  final pulumi.Input<String?>? servicePrincipalKey,

  /// The tenant id or name in which to authenticate against the Azure SQL Managed Instance.
  final pulumi.Input<String?>? tenant,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'connectionString': ?connectionString,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'integrationRuntimeName': ?integrationRuntimeName,
      'keyVaultConnectionString':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceSqlManagedInstanceKeyVaultConnectionString,
            Map<String, dynamic>
          >(keyVaultConnectionString, (value) => value.toMap()),
      'keyVaultPassword':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceSqlManagedInstanceKeyVaultPassword,
            Map<String, dynamic>
          >(keyVaultPassword, (value) => value.toMap()),
      'name': ?name,
      'parameters': ?parameters,
      'servicePrincipalId': ?servicePrincipalId,
      'servicePrincipalKey': ?servicePrincipalKey,
      'tenant': ?tenant,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
        LinkedServiceSqlManagedInstanceKeyVaultConnectionString.fromMap,
      ),
      keyVaultPassword: pulumi.decodeOptionalObjectInput(
        map['keyVaultPassword'],
        LinkedServiceSqlManagedInstanceKeyVaultPassword.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      servicePrincipalId: pulumi.decodeOptionalInput(
        map['servicePrincipalId'],
        pulumi.decodeString,
      ),
      servicePrincipalKey: pulumi.decodeOptionalInput(
        map['servicePrincipalKey'],
        pulumi.decodeString,
      ),
      tenant: pulumi.decodeOptionalInput(map['tenant'], pulumi.decodeString),
    );
  }
}
