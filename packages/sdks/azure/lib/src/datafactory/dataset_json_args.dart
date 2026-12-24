// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_json_azure_blob_storage_location.dart';
import 'dataset_json_http_server_location.dart';
import 'dataset_json_schema_column.dart';

/// {@template pulumi_datafactory_dataset_json_dataset_json_args_doc}
/// The set of arguments for DatasetJson.
/// {@endtemplate}
/// {@macro pulumi_datafactory_dataset_json_dataset_json_args_doc}
class const DatasetJsonArgs({
  /// A map of additional properties to associate with the Data Factory Dataset.
  ///
  /// The following supported arguments are specific to JSON Dataset:
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Dataset.
  final pulumi.Input<List<String>?>? annotations,

  /// A `azureBlobStorageLocation` block as defined below.
  ///
  /// The following supported arguments are specific to Delimited Text Dataset:
  final pulumi.Input<DatasetJsonAzureBlobStorageLocation?>?
  azureBlobStorageLocation,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Dataset.
  final pulumi.Input<String?>? description,

  /// The encoding format for the file.
  final pulumi.Input<String?>? encoding,

  /// The folder that this Dataset is in. If not specified, the Dataset will appear at the root level.
  final pulumi.Input<String?>? folder,

  /// A `httpServerLocation` block as defined below.
  final pulumi.Input<DatasetJsonHttpServerLocation?>? httpServerLocation,

  /// The Data Factory Linked Service name in which to associate the Dataset with.
  required final pulumi.Input<String> linkedServiceName,

  /// Specifies the name of the Data Factory Dataset. Changing this forces a new resource to be created. Must be globally unique. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Dataset.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// A `schemaColumn` block as defined below.
  final pulumi.Input<List<DatasetJsonSchemaColumn>?>? schemaColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'azureBlobStorageLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetJsonAzureBlobStorageLocation,
            Map<String, dynamic>
          >(azureBlobStorageLocation, (value) => value.toMap()),
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'encoding': ?encoding,
      'folder': ?folder,
      'httpServerLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetJsonHttpServerLocation,
            Map<String, dynamic>
          >(httpServerLocation, (value) => value.toMap()),
      'linkedServiceName': linkedServiceName,
      'name': ?name,
      'parameters': ?parameters,
      'schemaColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetJsonSchemaColumn>,
            List<Map<String, dynamic>>
          >(
            schemaColumns,
            (value) =>
                pulumi.Input.encodeList<
                  DatasetJsonSchemaColumn,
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
      azureBlobStorageLocation: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorageLocation'],
        DatasetJsonAzureBlobStorageLocation.fromMap,
      ),
      dataFactoryId: pulumi.decodeInput(
        map['dataFactoryId'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      httpServerLocation: pulumi.decodeOptionalObjectInput(
        map['httpServerLocation'],
        DatasetJsonHttpServerLocation.fromMap,
      ),
      linkedServiceName: pulumi.decodeInput(
        map['linkedServiceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      schemaColumns: pulumi.decodeOptionalInput(
        map['schemaColumns'],
        (value) =>
            pulumi.decodeObjectList(value, DatasetJsonSchemaColumn.fromMap),
      ),
    );
  }
}
