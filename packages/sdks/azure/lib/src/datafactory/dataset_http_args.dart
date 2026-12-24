// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_http_schema_column.dart';

/// {@template pulumi_datafactory_dataset_http_dataset_http_args_doc}
/// The set of arguments for DatasetHttp.
/// {@endtemplate}
/// {@macro pulumi_datafactory_dataset_http_dataset_http_args_doc}
class const DatasetHttpArgs({
  /// A map of additional properties to associate with the Data Factory Dataset.
  ///
  /// The following supported arguments are specific to HTTP Dataset:
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Dataset.
  final pulumi.Input<List<String>?>? annotations,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Dataset.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, the Dataset will appear at the root level.
  final pulumi.Input<String?>? folder,

  /// The Data Factory Linked Service name in which to associate the Dataset with.
  required final pulumi.Input<String> linkedServiceName,

  /// Specifies the name of the Data Factory Dataset. Changing this forces a new resource to be created. Must be globally unique. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Dataset.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The relative URL based on the URL in the HTTP Linked Service.
  final pulumi.Input<String?>? relativeUrl,

  /// The body for the HTTP request.
  final pulumi.Input<String?>? requestBody,

  /// The HTTP method for the HTTP request. (e.g. GET, POST)
  final pulumi.Input<String?>? requestMethod,

  /// A `schemaColumn` block as defined below.
  final pulumi.Input<List<DatasetHttpSchemaColumn>?>? schemaColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'folder': ?folder,
      'linkedServiceName': linkedServiceName,
      'name': ?name,
      'parameters': ?parameters,
      'relativeUrl': ?relativeUrl,
      'requestBody': ?requestBody,
      'requestMethod': ?requestMethod,
      'schemaColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetHttpSchemaColumn>,
            List<Map<String, dynamic>>
          >(
            schemaColumns,
            (value) =>
                pulumi.Input.encodeList<
                  DatasetHttpSchemaColumn,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      linkedServiceName: pulumi.decodeInput(
        map['linkedServiceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      relativeUrl: pulumi.decodeOptionalInput(
        map['relativeUrl'],
        pulumi.decodeString,
      ),
      requestBody: pulumi.decodeOptionalInput(
        map['requestBody'],
        pulumi.decodeString,
      ),
      requestMethod: pulumi.decodeOptionalInput(
        map['requestMethod'],
        pulumi.decodeString,
      ),
      schemaColumns: pulumi.decodeOptionalInput(
        map['schemaColumns'],
        (value) =>
            pulumi.decodeObjectList(value, DatasetHttpSchemaColumn.fromMap),
      ),
    );
  }
}
