// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_parquet_azure_blob_fs_location.dart';
import 'dataset_parquet_azure_blob_storage_location.dart';
import 'dataset_parquet_http_server_location.dart';
import 'dataset_parquet_schema_column.dart';

/// {@template pulumi_datafactory_dataset_parquet_dataset_parquet_args_doc}
/// The set of arguments for DatasetParquet.
/// {@endtemplate}
/// {@macro pulumi_datafactory_dataset_parquet_dataset_parquet_args_doc}
class const DatasetParquetArgs({
  /// A map of additional properties to associate with the Data Factory Dataset.
  ///
  /// The following supported locations for a Parquet Dataset:
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Dataset.
  final pulumi.Input<List<String>?>? annotations,

  /// A `azureBlobFsLocation` block as defined below.
  final pulumi.Input<DatasetParquetAzureBlobFsLocation?>? azureBlobFsLocation,

  /// A `azureBlobStorageLocation` block as defined below.
  ///
  /// The following supported arguments are specific to Parquet Dataset:
  final pulumi.Input<DatasetParquetAzureBlobStorageLocation?>?
  azureBlobStorageLocation,

  /// The compression codec used to read/write text files. Valid values are `bzip2`, `gzip`, `deflate`, `ZipDeflate`, `TarGzip`, `Tar`, `snappy`, or `lz4`. Please note these values are case-sensitive.
  final pulumi.Input<String?>? compressionCodec,

  /// Specifies the compression level. Possible values are `Optimal` and `Fastest`,
  final pulumi.Input<String?>? compressionLevel,

  /// The Data Factory ID in which to associate the Dataset with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Dataset.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, the Dataset will appear at the root level.
  final pulumi.Input<String?>? folder,

  /// A `httpServerLocation` block as defined below.
  final pulumi.Input<DatasetParquetHttpServerLocation?>? httpServerLocation,

  /// The Data Factory Linked Service name in which to associate the Dataset with.
  required final pulumi.Input<String> linkedServiceName,

  /// Specifies the name of the Data Factory Dataset. Changing this forces a new resource to be created. Must be globally unique. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// A map of parameters to associate with the Data Factory Dataset.
  final pulumi.Input<Map<String, String>?>? parameters,

  /// A `schemaColumn` block as defined below.
  final pulumi.Input<List<DatasetParquetSchemaColumn>?>? schemaColumns,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'azureBlobFsLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetParquetAzureBlobFsLocation,
            Map<String, dynamic>
          >(azureBlobFsLocation, (value) => value.toMap()),
      'azureBlobStorageLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetParquetAzureBlobStorageLocation,
            Map<String, dynamic>
          >(azureBlobStorageLocation, (value) => value.toMap()),
      'compressionCodec': ?compressionCodec,
      'compressionLevel': ?compressionLevel,
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'folder': ?folder,
      'httpServerLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetParquetHttpServerLocation,
            Map<String, dynamic>
          >(httpServerLocation, (value) => value.toMap()),
      'linkedServiceName': linkedServiceName,
      'name': ?name,
      'parameters': ?parameters,
      'schemaColumns':
          ?pulumi.Input.mapOptionalInputValue<
            List<DatasetParquetSchemaColumn>,
            List<Map<String, dynamic>>
          >(
            schemaColumns,
            (value) =>
                pulumi.Input.encodeList<
                  DatasetParquetSchemaColumn,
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
        DatasetParquetAzureBlobFsLocation.fromMap,
      ),
      azureBlobStorageLocation: pulumi.decodeOptionalObjectInput(
        map['azureBlobStorageLocation'],
        DatasetParquetAzureBlobStorageLocation.fromMap,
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
      folder: pulumi.decodeOptionalInput(map['folder'], pulumi.decodeString),
      httpServerLocation: pulumi.decodeOptionalObjectInput(
        map['httpServerLocation'],
        DatasetParquetHttpServerLocation.fromMap,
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
            pulumi.decodeObjectList(value, DatasetParquetSchemaColumn.fromMap),
      ),
    );
  }
}
