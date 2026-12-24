import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_s3_compatible_location.dart';
import 'amazon_s3_location.dart';
import 'azure_blob_fslocation.dart';
import 'azure_blob_storage_location.dart';
import 'azure_data_lake_store_location.dart';
import 'azure_file_storage_location.dart';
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

/// Delimited text dataset.
class const DelimitedTextDataset({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The column delimiter. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? columnDelimiter,

  /// The data compressionCodec. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? compressionCodec,

  /// The data compression method used for DelimitedText.
  final pulumi.Input<dynamic>? compressionLevel,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The code page name of the preferred encoding. If miss, the default value is UTF-8, unless BOM denotes another Unicode encoding. Refer to the name column of the table in the following link to set supported values: https://msdn.microsoft.com/library/system.text.encoding.aspx. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? encodingName,

  /// The escape character. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? escapeChar,

  /// When used as input, treat the first row of data as headers. When used as output,write the headers into the output as the first row of data. The default value is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? firstRowAsHeader,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolder?>? folder,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedServiceName,

  /// The location of the delimited text storage.
  required final pulumi.Input<dynamic> location,

  /// The null value string. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? nullValue,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// The quote character. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? quoteChar,

  /// The row delimiter. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? rowDelimiter,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'DelimitedText'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [location].
  pulumi.Output<DelimitedTextDatasetLocationUnion> get locationValue =>
      pulumi.decodeUnionInput<DelimitedTextDatasetLocationUnion>(
        location,
        DelimitedTextDatasetLocationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'columnDelimiter': ?columnDelimiter,
      'compressionCodec': ?compressionCodec,
      'compressionLevel': ?compressionLevel,
      'description': ?description,
      'encodingName': ?encodingName,
      'escapeChar': ?escapeChar,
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
      'quoteChar': ?quoteChar,
      'rowDelimiter': ?rowDelimiter,
      'schema': ?schema,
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
      columnDelimiter: pulumi.decodeOptionalInput(
        map['columnDelimiter'],
        (value) => value,
      ),
      compressionCodec: pulumi.decodeOptionalInput(
        map['compressionCodec'],
        (value) => value,
      ),
      compressionLevel: pulumi.decodeOptionalInput(
        map['compressionLevel'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encodingName: pulumi.decodeOptionalInput(
        map['encodingName'],
        (value) => value,
      ),
      escapeChar: pulumi.decodeOptionalInput(
        map['escapeChar'],
        (value) => value,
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
      quoteChar: pulumi.decodeOptionalInput(map['quoteChar'], (value) => value),
      rowDelimiter: pulumi.decodeOptionalInput(
        map['rowDelimiter'],
        (value) => value,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      structure: pulumi.decodeOptionalInput(map['structure'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class DelimitedTextDatasetLocationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DelimitedTextDatasetLocationUnion item => item,
    AmazonS3CompatibleLocation item =>
      DelimitedTextDatasetLocationUnionAsAmazonS3CompatibleLocation(item),
    AmazonS3Location item =>
      DelimitedTextDatasetLocationUnionAsAmazonS3Location(item),
    AzureBlobFSLocation item =>
      DelimitedTextDatasetLocationUnionAsAzureBlobFSLocation(item),
    AzureBlobStorageLocation item =>
      DelimitedTextDatasetLocationUnionAsAzureBlobStorageLocation(item),
    AzureDataLakeStoreLocation item =>
      DelimitedTextDatasetLocationUnionAsAzureDataLakeStoreLocation(item),
    AzureFileStorageLocation item =>
      DelimitedTextDatasetLocationUnionAsAzureFileStorageLocation(item),
    FileServerLocation item =>
      DelimitedTextDatasetLocationUnionAsFileServerLocation(item),
    FtpServerLocation item =>
      DelimitedTextDatasetLocationUnionAsFtpServerLocation(item),
    GoogleCloudStorageLocation item =>
      DelimitedTextDatasetLocationUnionAsGoogleCloudStorageLocation(item),
    HdfsLocation item => DelimitedTextDatasetLocationUnionAsHdfsLocation(item),
    HttpServerLocation item =>
      DelimitedTextDatasetLocationUnionAsHttpServerLocation(item),
    LakeHouseLocation item =>
      DelimitedTextDatasetLocationUnionAsLakeHouseLocation(item),
    OracleCloudStorageLocation item =>
      DelimitedTextDatasetLocationUnionAsOracleCloudStorageLocation(item),
    SftpLocation item => DelimitedTextDatasetLocationUnionAsSftpLocation(item),
    Map map => pulumi.decodeObject(
      map,
      DelimitedTextDatasetLocationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DelimitedTextDatasetLocationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleLocation' =>
      DelimitedTextDatasetLocationUnionAsAmazonS3CompatibleLocation(
        AmazonS3CompatibleLocation.fromMap(map),
      ),
    'AmazonS3Location' => DelimitedTextDatasetLocationUnionAsAmazonS3Location(
      AmazonS3Location.fromMap(map),
    ),
    'AzureBlobFSLocation' =>
      DelimitedTextDatasetLocationUnionAsAzureBlobFSLocation(
        AzureBlobFSLocation.fromMap(map),
      ),
    'AzureBlobStorageLocation' =>
      DelimitedTextDatasetLocationUnionAsAzureBlobStorageLocation(
        AzureBlobStorageLocation.fromMap(map),
      ),
    'AzureDataLakeStoreLocation' =>
      DelimitedTextDatasetLocationUnionAsAzureDataLakeStoreLocation(
        AzureDataLakeStoreLocation.fromMap(map),
      ),
    'AzureFileStorageLocation' =>
      DelimitedTextDatasetLocationUnionAsAzureFileStorageLocation(
        AzureFileStorageLocation.fromMap(map),
      ),
    'FileServerLocation' =>
      DelimitedTextDatasetLocationUnionAsFileServerLocation(
        FileServerLocation.fromMap(map),
      ),
    'FtpServerLocation' => DelimitedTextDatasetLocationUnionAsFtpServerLocation(
      FtpServerLocation.fromMap(map),
    ),
    'GoogleCloudStorageLocation' =>
      DelimitedTextDatasetLocationUnionAsGoogleCloudStorageLocation(
        GoogleCloudStorageLocation.fromMap(map),
      ),
    'HdfsLocation' => DelimitedTextDatasetLocationUnionAsHdfsLocation(
      HdfsLocation.fromMap(map),
    ),
    'HttpServerLocation' =>
      DelimitedTextDatasetLocationUnionAsHttpServerLocation(
        HttpServerLocation.fromMap(map),
      ),
    'LakeHouseLocation' => DelimitedTextDatasetLocationUnionAsLakeHouseLocation(
      LakeHouseLocation.fromMap(map),
    ),
    'OracleCloudStorageLocation' =>
      DelimitedTextDatasetLocationUnionAsOracleCloudStorageLocation(
        OracleCloudStorageLocation.fromMap(map),
      ),
    'SftpLocation' => DelimitedTextDatasetLocationUnionAsSftpLocation(
      SftpLocation.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown DelimitedTextDatasetLocationUnion discriminator',
    ),
  };
}

final class const DelimitedTextDatasetLocationUnionAsAmazonS3CompatibleLocation(
  final AmazonS3CompatibleLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsAmazonS3Location(
  final AmazonS3Location value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Location',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsAzureBlobFSLocation(
  final AzureBlobFSLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsAzureBlobStorageLocation(
  final AzureBlobStorageLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsAzureDataLakeStoreLocation(
  final AzureDataLakeStoreLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsAzureFileStorageLocation(
  final AzureFileStorageLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsFileServerLocation(
  final FileServerLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsFtpServerLocation(
  final FtpServerLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FtpServerLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsGoogleCloudStorageLocation(
  final GoogleCloudStorageLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsHdfsLocation(
  final HdfsLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsLocation', ...value.toMap()};
}

final class const DelimitedTextDatasetLocationUnionAsHttpServerLocation(
  final HttpServerLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpServerLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsLakeHouseLocation(
  final LakeHouseLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsOracleCloudStorageLocation(
  final OracleCloudStorageLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetLocationUnionAsSftpLocation(
  final SftpLocation value,
) extends DelimitedTextDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SftpLocation', ...value.toMap()};
}
