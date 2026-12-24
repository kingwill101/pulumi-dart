import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_s3_compatible_location.dart';
import 'amazon_s3_location.dart';
import 'azure_blob_fslocation.dart';
import 'azure_blob_storage_location.dart';
import 'azure_data_lake_store_location.dart';
import 'azure_file_storage_location.dart';
import 'dataset_compression.dart';
import 'dataset_folder.dart';
import 'file_server_location.dart';
import 'ftp_server_location.dart';
import 'google_cloud_storage_location.dart';
import 'hdfs_location.dart';
import 'http_server_location.dart';
import 'lake_house_location.dart';
import 'linked_service_reference.dart';
import 'oracle_cloud_storage_location.dart';
import 'parameter_specification.dart';
import 'sftp_location.dart';

/// Excel dataset.
class const ExcelDataset({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compression method used for the json dataset.
  final pulumi.Input<DatasetCompression?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// When used as input, treat the first row of data as headers. When used as output,write the headers into the output as the first row of data. The default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? firstRowAsHeader,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolder?>? folder,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedServiceName,

  /// The location of the excel storage.
  required final pulumi.Input<dynamic> location,

  /// The null value string. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? nullValue,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The partial data of one sheet. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? range,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// The sheet index of excel file and default value is 0. Type: integer (or Expression with resultType integer)
  final pulumi.Input<dynamic>? sheetIndex,

  /// The sheet name of excel file. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? sheetName,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'Excel'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [location].
  pulumi.Output<ExcelDatasetLocationUnion> get locationValue =>
      pulumi.decodeUnionInput<ExcelDatasetLocationUnion>(
        location,
        ExcelDatasetLocationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetCompression,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
      'description': ?description,
      'firstRowAsHeader': ?firstRowAsHeader,
      'folder':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetFolder,
            Map<String, dynamic>
          >(folder, (value) => value.toMap()),
      'linkedServiceName':
          pulumi.Input.mapInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'location': location,
      'nullValue': ?nullValue,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecification>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecification,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'range': ?range,
      'schema': ?schema,
      'sheetIndex': ?sheetIndex,
      'sheetName': ?sheetName,
      'structure': ?structure,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      annotations: pulumi.decodeOptionalInput(
        map['annotations'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      compression: pulumi.decodeOptionalObjectInput(
        map['compression'],
        DatasetCompression.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      firstRowAsHeader: pulumi.decodeOptionalInput(
        map['firstRowAsHeader'],
        (value) => value,
      ),
      folder: pulumi.decodeOptionalObjectInput(
        map['folder'],
        DatasetFolder.fromMap,
      ),
      linkedServiceName: pulumi.decodeObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], (value) => value),
      nullValue: pulumi.decodeOptionalInput(map['nullValue'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      range: pulumi.decodeOptionalInput(map['range'], (value) => value),
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      sheetIndex: pulumi.decodeOptionalInput(
        map['sheetIndex'],
        (value) => value,
      ),
      sheetName: pulumi.decodeOptionalInput(map['sheetName'], (value) => value),
      structure: pulumi.decodeOptionalInput(map['structure'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ExcelDatasetLocationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ExcelDatasetLocationUnion item => item,
    AmazonS3CompatibleLocation item =>
      ExcelDatasetLocationUnionAsAmazonS3CompatibleLocation(item),
    AmazonS3Location item => ExcelDatasetLocationUnionAsAmazonS3Location(item),
    AzureBlobFSLocation item => ExcelDatasetLocationUnionAsAzureBlobFSLocation(
      item,
    ),
    AzureBlobStorageLocation item =>
      ExcelDatasetLocationUnionAsAzureBlobStorageLocation(item),
    AzureDataLakeStoreLocation item =>
      ExcelDatasetLocationUnionAsAzureDataLakeStoreLocation(item),
    AzureFileStorageLocation item =>
      ExcelDatasetLocationUnionAsAzureFileStorageLocation(item),
    FileServerLocation item => ExcelDatasetLocationUnionAsFileServerLocation(
      item,
    ),
    FtpServerLocation item => ExcelDatasetLocationUnionAsFtpServerLocation(
      item,
    ),
    GoogleCloudStorageLocation item =>
      ExcelDatasetLocationUnionAsGoogleCloudStorageLocation(item),
    HdfsLocation item => ExcelDatasetLocationUnionAsHdfsLocation(item),
    HttpServerLocation item => ExcelDatasetLocationUnionAsHttpServerLocation(
      item,
    ),
    LakeHouseLocation item => ExcelDatasetLocationUnionAsLakeHouseLocation(
      item,
    ),
    OracleCloudStorageLocation item =>
      ExcelDatasetLocationUnionAsOracleCloudStorageLocation(item),
    SftpLocation item => ExcelDatasetLocationUnionAsSftpLocation(item),
    Map map => pulumi.decodeObject(map, ExcelDatasetLocationUnion.fromMap),
    _ => throw FormatException('Invalid ExcelDatasetLocationUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleLocation' =>
      ExcelDatasetLocationUnionAsAmazonS3CompatibleLocation(
        AmazonS3CompatibleLocation.fromMap(map),
      ),
    'AmazonS3Location' => ExcelDatasetLocationUnionAsAmazonS3Location(
      AmazonS3Location.fromMap(map),
    ),
    'AzureBlobFSLocation' => ExcelDatasetLocationUnionAsAzureBlobFSLocation(
      AzureBlobFSLocation.fromMap(map),
    ),
    'AzureBlobStorageLocation' =>
      ExcelDatasetLocationUnionAsAzureBlobStorageLocation(
        AzureBlobStorageLocation.fromMap(map),
      ),
    'AzureDataLakeStoreLocation' =>
      ExcelDatasetLocationUnionAsAzureDataLakeStoreLocation(
        AzureDataLakeStoreLocation.fromMap(map),
      ),
    'AzureFileStorageLocation' =>
      ExcelDatasetLocationUnionAsAzureFileStorageLocation(
        AzureFileStorageLocation.fromMap(map),
      ),
    'FileServerLocation' => ExcelDatasetLocationUnionAsFileServerLocation(
      FileServerLocation.fromMap(map),
    ),
    'FtpServerLocation' => ExcelDatasetLocationUnionAsFtpServerLocation(
      FtpServerLocation.fromMap(map),
    ),
    'GoogleCloudStorageLocation' =>
      ExcelDatasetLocationUnionAsGoogleCloudStorageLocation(
        GoogleCloudStorageLocation.fromMap(map),
      ),
    'HdfsLocation' => ExcelDatasetLocationUnionAsHdfsLocation(
      HdfsLocation.fromMap(map),
    ),
    'HttpServerLocation' => ExcelDatasetLocationUnionAsHttpServerLocation(
      HttpServerLocation.fromMap(map),
    ),
    'LakeHouseLocation' => ExcelDatasetLocationUnionAsLakeHouseLocation(
      LakeHouseLocation.fromMap(map),
    ),
    'OracleCloudStorageLocation' =>
      ExcelDatasetLocationUnionAsOracleCloudStorageLocation(
        OracleCloudStorageLocation.fromMap(map),
      ),
    'SftpLocation' => ExcelDatasetLocationUnionAsSftpLocation(
      SftpLocation.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ExcelDatasetLocationUnion discriminator',
    ),
  };
}

final class const ExcelDatasetLocationUnionAsAmazonS3CompatibleLocation(
  final AmazonS3CompatibleLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleLocation',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsAmazonS3Location(
  final AmazonS3Location value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Location',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsAzureBlobFSLocation(
  final AzureBlobFSLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSLocation',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsAzureBlobStorageLocation(
  final AzureBlobStorageLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageLocation',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsAzureDataLakeStoreLocation(
  final AzureDataLakeStoreLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreLocation',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsAzureFileStorageLocation(
  final AzureFileStorageLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageLocation',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsFileServerLocation(
  final FileServerLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerLocation',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsFtpServerLocation(
  final FtpServerLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FtpServerLocation',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsGoogleCloudStorageLocation(
  final GoogleCloudStorageLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsHdfsLocation(
  final HdfsLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsLocation', ...value.toMap()};
}

final class const ExcelDatasetLocationUnionAsHttpServerLocation(
  final HttpServerLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpServerLocation',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsLakeHouseLocation(
  final LakeHouseLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseLocation',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsOracleCloudStorageLocation(
  final OracleCloudStorageLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const ExcelDatasetLocationUnionAsSftpLocation(
  final SftpLocation value,
) extends ExcelDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SftpLocation', ...value.toMap()};
}
