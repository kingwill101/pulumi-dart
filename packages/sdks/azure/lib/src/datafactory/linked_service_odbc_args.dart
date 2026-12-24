// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'linked_service_odbc_basic_authentication.dart';

/// {@template pulumi_datafactory_linked_service_odbc_linked_service_odbc_args_doc}
/// The set of arguments for LinkedServiceOdbc.
/// {@endtemplate}
/// {@macro pulumi_datafactory_linked_service_odbc_linked_service_odbc_args_doc}
class const LinkedServiceOdbcArgs({
  /// A map of additional properties to associate with the Data Factory Linked Service ODBC.
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Linked Service ODBC.
  final pulumi.Input<List<String>?>? annotations,

  /// A `basicAuthentication` block as defined below.
  final pulumi.Input<LinkedServiceOdbcBasicAuthentication?>?
  basicAuthentication,

  /// The connection string in which to authenticate with ODBC.
  required final pulumi.Input<String> connectionString,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Linked Service ODBC.
  final pulumi.Input<String?>? description,

  /// The integration runtime reference to associate with the Data Factory Linked Service ODBC.
  final pulumi.Input<String?>? integrationRuntimeName,

  /// Specifies the name of the Data Factory Linked Service ODBC. Changing this forces a new resource to be created. Must be unique within a data factory. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Linked Service ODBC.
  final pulumi.Input<Map<String, String>?>? parameters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'basicAuthentication':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceOdbcBasicAuthentication,
            Map<String, dynamic>
          >(basicAuthentication, (value) => value.toMap()),
      'connectionString': connectionString,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'integrationRuntimeName': ?integrationRuntimeName,
      'name': ?name,
      'parameters': ?parameters,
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
      basicAuthentication: pulumi.decodeOptionalObjectInput(
        map['basicAuthentication'],
        LinkedServiceOdbcBasicAuthentication.fromMap,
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
      integrationRuntimeName: pulumi.decodeOptionalInput(
        map['integrationRuntimeName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
