// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'dataset_response_sql_data_path.dart';

/// Datastore and reference to location of data such as relativePath, Sql Query and etc.
class const DatasetResponseDataPath({
  /// Additional Properties.
  final pulumi.Input<Map<String, dynamic>?>? additionalProperties,

  /// Azure path for Azure Blob or File
  required final pulumi.Input<String> azureFilePath,

  /// Data store Name
  required final pulumi.Input<String> datastoreName,

  /// HTTP URL.
  required final pulumi.Input<String> httpUrl,

  /// Specify the partition format of path. Defaults to None.
  required final pulumi.Input<String> partitionFormat,

  /// Whether or not to ignore unmatched path.
  required final pulumi.Input<bool> partitionFormatIgnoreError,

  /// List of files expanded from a file GLOB specified
  required final pulumi.Input<List<String>> paths,

  /// Relative path in the data store
  required final pulumi.Input<String> relativePath,

  /// Sql Query/Table/Stored Procedure details.
  final pulumi.Input<DatasetResponseSqlDataPath?>? sqlDataPath,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalProperties': ?additionalProperties,
      'azureFilePath': azureFilePath,
      'datastoreName': datastoreName,
      'httpUrl': httpUrl,
      'partitionFormat': partitionFormat,
      'partitionFormatIgnoreError': partitionFormatIgnoreError,
      'paths': paths,
      'relativePath': relativePath,
      'sqlDataPath':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetResponseSqlDataPath,
            Map<String, dynamic>
          >(sqlDataPath, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalProperties: pulumi.decodeOptionalInput(
        map['additionalProperties'],
        (value) => pulumi.decodeMap(value, (value) => value),
      ),
      azureFilePath: pulumi.decodeInput(
        map['azureFilePath'],
        pulumi.decodeString,
      ),
      datastoreName: pulumi.decodeInput(
        map['datastoreName'],
        pulumi.decodeString,
      ),
      httpUrl: pulumi.decodeInput(map['httpUrl'], pulumi.decodeString),
      partitionFormat: pulumi.decodeInput(
        map['partitionFormat'],
        pulumi.decodeString,
      ),
      partitionFormatIgnoreError: pulumi.decodeInput(
        map['partitionFormatIgnoreError'],
        pulumi.decodeBool,
      ),
      paths: pulumi.decodeInput(
        map['paths'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      relativePath: pulumi.decodeInput(
        map['relativePath'],
        pulumi.decodeString,
      ),
      sqlDataPath: pulumi.decodeOptionalObjectInput(
        map['sqlDataPath'],
        DatasetResponseSqlDataPath.fromMap,
      ),
    );
  }
}
