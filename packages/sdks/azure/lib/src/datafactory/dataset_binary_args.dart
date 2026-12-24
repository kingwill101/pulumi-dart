// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_binary_azure_blob_storage_location.dart';
import 'dataset_binary_compression.dart';
import 'dataset_binary_http_server_location.dart';
import 'dataset_binary_sftp_server_location.dart';

/// {@template pulumi_datafactory_dataset_binary_dataset_binary_args_doc}
/// The set of arguments for DatasetBinary.
/// {@endtemplate}
/// {@macro pulumi_datafactory_dataset_binary_dataset_binary_args_doc}
class const DatasetBinaryArgs({
  /// A map of additional properties to associate with the Data Factory Binary Dataset.
  final pulumi.Input<Map<String, String>?>? additionalProperties,

  /// List of tags that can be used for describing the Data Factory Binary Dataset.
  final pulumi.Input<List<String>?>? annotations,

  /// A `azureBlobStorageLocation` block as defined below.
  final pulumi.Input<DatasetBinaryAzureBlobStorageLocation?>?
  azureBlobStorageLocation,

  /// A `compression` block as defined below.
  final pulumi.Input<DatasetBinaryCompression?>? compression,

  /// The Data Factory ID in which to associate the Linked Service with. Changing this forces a new resource.
  required final pulumi.Input<String> dataFactoryId,

  /// The description for the Data Factory Dataset.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, the Dataset will appear at the root level.
  final pulumi.Input<String?>? folder,

  /// A `httpServerLocation` block as defined below.
  final pulumi.Input<DatasetBinaryHttpServerLocation?>? httpServerLocation,

  /// The Data Factory Linked Service name in which to associate the Binary Dataset with.
  required final pulumi.Input<String> linkedServiceName,

  /// Specifies the name of the Data Factory Binary Dataset. Changing this forces a new resource to be created. Must be globally unique. See the [Microsoft documentation](https://docs.microsoft.com/azure/data-factory/naming-rules) for all restrictions.
  final pulumi.Input<String?>? name,

  /// Specifies a list of parameters to associate with the Data Factory Binary Dataset.
  ///
  /// The following supported locations for a Binary Dataset. One of these should be specified:
  final pulumi.Input<Map<String, String>?>? parameters,

  /// A `sftpServerLocation` block as defined below.
  final pulumi.Input<DatasetBinarySftpServerLocation?>? sftpServerLocation,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'annotations': ?annotations,
      'azureBlobStorageLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetBinaryAzureBlobStorageLocation,
            Map<String, dynamic>
          >(azureBlobStorageLocation, (value) => value.toMap()),
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetBinaryCompression,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'dataFactoryId': dataFactoryId,
      'description': ?description,
      'folder': ?folder,
      'httpServerLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetBinaryHttpServerLocation,
            Map<String, dynamic>
          >(httpServerLocation, (value) => value.toMap()),
      'linkedServiceName': linkedServiceName,
      'name': ?name,
      'parameters': ?parameters,
      'sftpServerLocation':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetBinarySftpServerLocation,
            Map<String, dynamic>
          >(sftpServerLocation, (value) => value.toMap()),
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
        DatasetBinaryAzureBlobStorageLocation.fromMap,
      ),
      compression: pulumi.decodeOptionalObjectInput(
        map['compression'],
        DatasetBinaryCompression.fromMap,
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
        DatasetBinaryHttpServerLocation.fromMap,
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
      sftpServerLocation: pulumi.decodeOptionalObjectInput(
        map['sftpServerLocation'],
        DatasetBinarySftpServerLocation.fromMap,
      ),
    );
  }
}
