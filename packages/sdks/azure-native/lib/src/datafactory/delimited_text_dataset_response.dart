import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_s3_compatible_location_response.dart';
import 'amazon_s3_location_response.dart';
import 'azure_blob_fslocation_response.dart';
import 'azure_blob_storage_location_response.dart';
import 'azure_data_lake_store_location_response.dart';
import 'azure_file_storage_location_response.dart';
import 'dataset_folder_response.dart';
import 'file_server_location_response.dart';
import 'ftp_server_location_response.dart';
import 'google_cloud_storage_location_response.dart';
import 'hdfs_location_response.dart';
import 'http_server_location_response.dart';
import 'lake_house_location_response.dart';
import 'linked_service_reference_response.dart';
import 'oracle_cloud_storage_location_response.dart';
import 'parameter_specification_response.dart';
import 'sftp_location_response.dart';

/// Delimited text dataset.
class const DelimitedTextDatasetResponse({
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
  final pulumi.Input<DatasetFolderResponse?>? folder,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// The location of the delimited text storage.
  required final pulumi.Input<dynamic> location,

  /// The null value string. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? nullValue,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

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
  pulumi.Output<DelimitedTextDatasetResponseLocationUnion> get locationValue =>
      pulumi.decodeUnionInput<DelimitedTextDatasetResponseLocationUnion>(
        location,
        DelimitedTextDatasetResponseLocationUnion.fromValue,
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
            DatasetFolderResponse,
            Map<String, dynamic>
          >(folder, (value) => value.toMap()),
      'linkedServiceName':
          pulumi.Input.mapInputValue<
            LinkedServiceReferenceResponse,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'location': location,
      'nullValue': ?nullValue,
      'parameters':
          ?pulumi.Input.mapOptionalInputValue<
            Map<String, ParameterSpecificationResponse>,
            Map<String, Map<String, dynamic>>
          >(
            parameters,
            (value) =>
                pulumi.Input.encodeMapValues<
                  ParameterSpecificationResponse,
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
        DatasetFolderResponse.fromMap,
      ),
      linkedServiceName: pulumi.decodeObjectInput(
        map['linkedServiceName'],
        LinkedServiceReferenceResponse.fromMap,
      ),
      location: pulumi.decodeInput(map['location'], (value) => value),
      nullValue: pulumi.decodeOptionalInput(map['nullValue'], (value) => value),
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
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
sealed class DelimitedTextDatasetResponseLocationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DelimitedTextDatasetResponseLocationUnion item => item,
    AmazonS3CompatibleLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
        item,
      ),
    AmazonS3LocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsAmazonS3LocationResponse(item),
    AzureBlobFSLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(
        item,
      ),
    AzureBlobStorageLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
        item,
      ),
    AzureDataLakeStoreLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
        item,
      ),
    AzureFileStorageLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
        item,
      ),
    FileServerLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsFileServerLocationResponse(
        item,
      ),
    FtpServerLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsFtpServerLocationResponse(
        item,
      ),
    GoogleCloudStorageLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
        item,
      ),
    HdfsLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsHdfsLocationResponse(item),
    HttpServerLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsHttpServerLocationResponse(
        item,
      ),
    LakeHouseLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsLakeHouseLocationResponse(
        item,
      ),
    OracleCloudStorageLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
        item,
      ),
    SftpLocationResponse item =>
      DelimitedTextDatasetResponseLocationUnionAsSftpLocationResponse(item),
    Map map => pulumi.decodeObject(
      map,
      DelimitedTextDatasetResponseLocationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DelimitedTextDatasetResponseLocationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
        AmazonS3CompatibleLocationResponse.fromMap(map),
      ),
    'AmazonS3Location' =>
      DelimitedTextDatasetResponseLocationUnionAsAmazonS3LocationResponse(
        AmazonS3LocationResponse.fromMap(map),
      ),
    'AzureBlobFSLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(
        AzureBlobFSLocationResponse.fromMap(map),
      ),
    'AzureBlobStorageLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
        AzureBlobStorageLocationResponse.fromMap(map),
      ),
    'AzureDataLakeStoreLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
        AzureDataLakeStoreLocationResponse.fromMap(map),
      ),
    'AzureFileStorageLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
        AzureFileStorageLocationResponse.fromMap(map),
      ),
    'FileServerLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsFileServerLocationResponse(
        FileServerLocationResponse.fromMap(map),
      ),
    'FtpServerLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsFtpServerLocationResponse(
        FtpServerLocationResponse.fromMap(map),
      ),
    'GoogleCloudStorageLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
        GoogleCloudStorageLocationResponse.fromMap(map),
      ),
    'HdfsLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsHdfsLocationResponse(
        HdfsLocationResponse.fromMap(map),
      ),
    'HttpServerLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsHttpServerLocationResponse(
        HttpServerLocationResponse.fromMap(map),
      ),
    'LakeHouseLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsLakeHouseLocationResponse(
        LakeHouseLocationResponse.fromMap(map),
      ),
    'OracleCloudStorageLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
        OracleCloudStorageLocationResponse.fromMap(map),
      ),
    'SftpLocation' =>
      DelimitedTextDatasetResponseLocationUnionAsSftpLocationResponse(
        SftpLocationResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DelimitedTextDatasetResponseLocationUnion discriminator',
    ),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
  final AmazonS3CompatibleLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsAmazonS3LocationResponse(
  final AmazonS3LocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Location',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(
  final AzureBlobFSLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
  final AzureBlobStorageLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
  final AzureDataLakeStoreLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
  final AzureFileStorageLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsFileServerLocationResponse(
  final FileServerLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsFtpServerLocationResponse(
  final FtpServerLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FtpServerLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
  final GoogleCloudStorageLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsHdfsLocationResponse(
  final HdfsLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsLocation', ...value.toMap()};
}

final class const DelimitedTextDatasetResponseLocationUnionAsHttpServerLocationResponse(
  final HttpServerLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpServerLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsLakeHouseLocationResponse(
  final LakeHouseLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
  final OracleCloudStorageLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const DelimitedTextDatasetResponseLocationUnionAsSftpLocationResponse(
  final SftpLocationResponse value,
) extends DelimitedTextDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SftpLocation', ...value.toMap()};
}
