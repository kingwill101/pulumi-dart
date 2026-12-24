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

/// Parquet dataset.
class const ParquetDatasetResponse({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compressionCodec. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? compressionCodec,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolderResponse?>? folder,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// The location of the parquet storage.
  required final pulumi.Input<dynamic> location,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'Parquet'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [location].
  pulumi.Output<ParquetDatasetResponseLocationUnion> get locationValue =>
      pulumi.decodeUnionInput<ParquetDatasetResponseLocationUnion>(
        location,
        ParquetDatasetResponseLocationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'compressionCodec': ?compressionCodec,
      'description': ?description,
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
      compressionCodec: pulumi.decodeOptionalInput(
        map['compressionCodec'],
        (value) => value,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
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
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) => pulumi.decodeObjectMap(
          value,
          ParameterSpecificationResponse.fromMap,
        ),
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      structure: pulumi.decodeOptionalInput(map['structure'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ParquetDatasetResponseLocationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ParquetDatasetResponseLocationUnion item => item,
    AmazonS3CompatibleLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
        item,
      ),
    AmazonS3LocationResponse item =>
      ParquetDatasetResponseLocationUnionAsAmazonS3LocationResponse(item),
    AzureBlobFSLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(item),
    AzureBlobStorageLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
        item,
      ),
    AzureDataLakeStoreLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
        item,
      ),
    AzureFileStorageLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
        item,
      ),
    FileServerLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsFileServerLocationResponse(item),
    FtpServerLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsFtpServerLocationResponse(item),
    GoogleCloudStorageLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
        item,
      ),
    HdfsLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsHdfsLocationResponse(item),
    HttpServerLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsHttpServerLocationResponse(item),
    LakeHouseLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsLakeHouseLocationResponse(item),
    OracleCloudStorageLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
        item,
      ),
    SftpLocationResponse item =>
      ParquetDatasetResponseLocationUnionAsSftpLocationResponse(item),
    Map map => pulumi.decodeObject(
      map,
      ParquetDatasetResponseLocationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ParquetDatasetResponseLocationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleLocation' =>
      ParquetDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
        AmazonS3CompatibleLocationResponse.fromMap(map),
      ),
    'AmazonS3Location' =>
      ParquetDatasetResponseLocationUnionAsAmazonS3LocationResponse(
        AmazonS3LocationResponse.fromMap(map),
      ),
    'AzureBlobFSLocation' =>
      ParquetDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(
        AzureBlobFSLocationResponse.fromMap(map),
      ),
    'AzureBlobStorageLocation' =>
      ParquetDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
        AzureBlobStorageLocationResponse.fromMap(map),
      ),
    'AzureDataLakeStoreLocation' =>
      ParquetDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
        AzureDataLakeStoreLocationResponse.fromMap(map),
      ),
    'AzureFileStorageLocation' =>
      ParquetDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
        AzureFileStorageLocationResponse.fromMap(map),
      ),
    'FileServerLocation' =>
      ParquetDatasetResponseLocationUnionAsFileServerLocationResponse(
        FileServerLocationResponse.fromMap(map),
      ),
    'FtpServerLocation' =>
      ParquetDatasetResponseLocationUnionAsFtpServerLocationResponse(
        FtpServerLocationResponse.fromMap(map),
      ),
    'GoogleCloudStorageLocation' =>
      ParquetDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
        GoogleCloudStorageLocationResponse.fromMap(map),
      ),
    'HdfsLocation' => ParquetDatasetResponseLocationUnionAsHdfsLocationResponse(
      HdfsLocationResponse.fromMap(map),
    ),
    'HttpServerLocation' =>
      ParquetDatasetResponseLocationUnionAsHttpServerLocationResponse(
        HttpServerLocationResponse.fromMap(map),
      ),
    'LakeHouseLocation' =>
      ParquetDatasetResponseLocationUnionAsLakeHouseLocationResponse(
        LakeHouseLocationResponse.fromMap(map),
      ),
    'OracleCloudStorageLocation' =>
      ParquetDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
        OracleCloudStorageLocationResponse.fromMap(map),
      ),
    'SftpLocation' => ParquetDatasetResponseLocationUnionAsSftpLocationResponse(
      SftpLocationResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ParquetDatasetResponseLocationUnion discriminator',
    ),
  };
}

final class const ParquetDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
  final AmazonS3CompatibleLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleLocation',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsAmazonS3LocationResponse(
  final AmazonS3LocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Location',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(
  final AzureBlobFSLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSLocation',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
  final AzureBlobStorageLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageLocation',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
  final AzureDataLakeStoreLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreLocation',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
  final AzureFileStorageLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageLocation',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsFileServerLocationResponse(
  final FileServerLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerLocation',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsFtpServerLocationResponse(
  final FtpServerLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FtpServerLocation',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
  final GoogleCloudStorageLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsHdfsLocationResponse(
  final HdfsLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsLocation', ...value.toMap()};
}

final class const ParquetDatasetResponseLocationUnionAsHttpServerLocationResponse(
  final HttpServerLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpServerLocation',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsLakeHouseLocationResponse(
  final LakeHouseLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseLocation',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
  final OracleCloudStorageLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const ParquetDatasetResponseLocationUnionAsSftpLocationResponse(
  final SftpLocationResponse value,
) extends ParquetDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SftpLocation', ...value.toMap()};
}
