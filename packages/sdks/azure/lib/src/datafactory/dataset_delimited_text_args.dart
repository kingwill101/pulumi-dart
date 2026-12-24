// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_delimited_text_azure_blob_fs_location.dart';
import 'dataset_delimited_text_azure_blob_storage_location.dart';
import 'dataset_delimited_text_http_server_location.dart';
import 'dataset_delimited_text_schema_column.dart';

/// {@template pulumi_datafactory_dataset_delimited_text_dataset_delimited_text_args_doc}
/// The set of arguments for DatasetDelimitedText.
/// {@endtemplate}
/// {@macro pulumi_datafactory_dataset_delimited_text_dataset_delimited_text_args_doc}
class const DatasetDelimitedTextArgs({
  /// A map of additional properties to associate with the Data Factory Dataset.
  ///
  /// The following supported locations for a Delimited Text Dataset (exactly one of them must be set):
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Dataset.
  final pulumi.Input<List<String>?>? annotations,

  /// An `azureBlobFsLocation` block as defined below.
  final pulumi.Input<DatasetDelimitedTextAzureBlobFsLocation?>?
  azureBlobFsLocation,

  /// An `azureBlobStorageLocation` block as defined below.
  final pulumi.Input<DatasetDelimitedTextAzureBlobStorageLocation?>?
  azureBlobStorageLocation,

  /// The column delimiter. Defaults to `,`.
  final pulumi.Input<String?>? columnDelimiter,

  /// The compression codec used to read/write text files. Valid values are `None`, `bzip2`, `gzip`, `deflate`, `ZipDeflate`, `TarGzip`, `Tar`, `snappy` and `lz4`. Please note these values are case sensitive.
  final pulumi.Input<String?>? compressionCodec,

  /// The compression ratio for the Data Factory Dataset. Valid values are `Fastest` or `Optimal`. Please note these values are case sensitive.
  final pulumi.Input<String?>? compressionLevel,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Dataset.
  final pulumi.Input<String?>? description,

  /// The encoding format for the file.
  final pulumi.Input<String?>? encoding,

  /// The escape character. Defaults to `\`.
  final pulumi.Input<String?>? escapeCharacter,

  /// When used as input, treat the first row of data as headers. When used as output, write the headers into the output as the first row of data. Defaults to `false`.
  final pulumi.Input<bool?>? firstRowAsHeader,

  /// The folder that this Dataset is in. If not specified, the Dataset will appear at the root level.
  final pulumi.Input<String?>? folder,

  /// A `httpServerLocation` block as defined below.
  ///
  /// The following supported arguments are specific to Delimited Text Dataset:
  final pulumi.Input<DatasetDelimitedTextHttpServerLocation?>?
  httpServerLocation,

  /// The Data Factory Linked Service name in which to associate the Dataset with.
  required final pulumi.Input<String> linkedServiceName,

  /// Specifies the name of the Data Factory Dataset. Changing this forces a new resource to be created. Must be globally unique. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// The null value string. Defaults to `""`.
  final pulumi.Input<String?>? nullValue,

  /// A map of parameters to associate with the Data Factory Dataset.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// The quote character. Defaults to `"`.
  final pulumi.Input<String?>? quoteCharacter,

  /// The row delimiter. Defaults to any of the following values on read: `\r\n`, `\r`, `\n`, and `\n` or `\r\n` on write by mapping data flow and Copy activity respectively.
  final pulumi.Input<String?>? rowDelimiter,

  /// A `schemaColumn` block as defined below.
  final pulumi.Input<List<DatasetDelimitedTextSchemaColumn>?>? schemaColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'azureBlobFsLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetDelimitedTextAzureBlobFsLocation,
            Map<String, dynamic>
          >(azureBlobFsLocation, (value) => value.toMap()),
      'azureBlobStorageLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetDelimitedTextAzureBlobStorageLocation,
            Map<String, dynamic>
          >(azureBlobStorageLocation, (value) => value.toMap()),
      'columnDelimiter': ?columnDelimiter,
      'compressionCodec': ?compressionCodec,
      'compressionLevel': ?compressionLevel,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'encoding': ?encoding,
      'escapeCharacter': ?escapeCharacter,
      'firstRowAsHeader': ?firstRowAsHeader,
      'folder': ?folder,
      'httpServerLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetDelimitedTextHttpServerLocation,
            Map<String, dynamic>
          >(httpServerLocation, (value) => value.toMap()),
      'linkedServiceName': linkedServiceName,
      'name': ?name,
      'nullValue': ?nullValue,
      'parameters': ?parameters,
      'quoteCharacter': ?quoteCharacter,
      'rowDelimiter': ?rowDelimiter,
      'schemaColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetDelimitedTextSchemaColumn>,
            List<Map<String, dynamic>>
          >(
            schemaColumns,
            (value) =>
                pulumi.Input.encodeList<
                  DatasetDelimitedTextSchemaColumn,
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
      azureBlobFsLocation: pulumi.decodeOptionalObjectInput(
        map['azureBlobFsLocation'],
        DatasetDelimitedTextAzureBlobFsLocation.fromMap,
      ),
      azureBlobStorageLocation: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorageLocation'],
        DatasetDelimitedTextAzureBlobStorageLocation.fromMap,
      ),
      columnDelimiter: pulumi.decodeOptionalInput(
        map['columnDelimiter'],
        pulumi.decodeString,
      ),
      compressionCodec: pulumi.decodeOptionalInput(
        map['compressionCodec'],
        pulumi.decodeString,
      ),
      compressionLevel: pulumi.decodeOptionalInput(
        map['compressionLevel'],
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
      encoding: pulumi.decodeOptionalInput(
        map['encoding'],
        pulumi.decodeString,
      ),
      escapeCharacter: pulumi.decodeOptionalInput(
        map['escapeCharacter'],
        pulumi.decodeString,
      ),
      firstRowAsHeader: pulumi.decodeOptionalInput(
        map['firstRowAsHeader'],
        pulumi.decodeBool,
      ),
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      httpServerLocation: pulumi.decodeOptionalObjectInput(
        map['httpServerLocation'],
        DatasetDelimitedTextHttpServerLocation.fromMap,
      ),
      linkedServiceName: pulumi.decodeInput(
        map['linkedServiceName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      nullValue: pulumi.decodeOptionalInput(
        map['nullValue'],
        pulumi.decodeString,
      ),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      quoteCharacter: pulumi.decodeOptionalInput(
        map['quoteCharacter'],
        pulumi.decodeString,
      ),
      rowDelimiter: pulumi.decodeOptionalInput(
        map['rowDelimiter'],
        pulumi.decodeString,
      ),
      schemaColumns: pulumi.decodeOptionalInput(
        map['schemaColumns'],
        (value) => pulumi.decodeObjectList(
          value,
          DatasetDelimitedTextSchemaColumn.fromMap,
        ),
      ),
    );
  }
}
