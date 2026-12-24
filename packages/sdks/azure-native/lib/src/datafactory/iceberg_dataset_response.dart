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

/// Iceberg dataset.
class const IcebergDatasetResponse({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolderResponse?>? folder,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// The location of the iceberg storage. Setting a file name is not allowed for iceberg format.
  required final pulumi.Input<dynamic> location,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'Iceberg'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [location].
  pulumi.Output<IcebergDatasetResponseLocationUnion> get locationValue =>
      pulumi.decodeUnionInput<IcebergDatasetResponseLocationUnion>(
        location,
        IcebergDatasetResponseLocationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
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
sealed class IcebergDatasetResponseLocationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    IcebergDatasetResponseLocationUnion item => item,
    AmazonS3CompatibleLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
        item,
      ),
    AmazonS3LocationResponse item =>
      IcebergDatasetResponseLocationUnionAsAmazonS3LocationResponse(item),
    AzureBlobFSLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(item),
    AzureBlobStorageLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
        item,
      ),
    AzureDataLakeStoreLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
        item,
      ),
    AzureFileStorageLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
        item,
      ),
    FileServerLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsFileServerLocationResponse(item),
    FtpServerLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsFtpServerLocationResponse(item),
    GoogleCloudStorageLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
        item,
      ),
    HdfsLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsHdfsLocationResponse(item),
    HttpServerLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsHttpServerLocationResponse(item),
    LakeHouseLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsLakeHouseLocationResponse(item),
    OracleCloudStorageLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
        item,
      ),
    SftpLocationResponse item =>
      IcebergDatasetResponseLocationUnionAsSftpLocationResponse(item),
    Map map => pulumi.decodeObject(
      map,
      IcebergDatasetResponseLocationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid IcebergDatasetResponseLocationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleLocation' =>
      IcebergDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
        AmazonS3CompatibleLocationResponse.fromMap(map),
      ),
    'AmazonS3Location' =>
      IcebergDatasetResponseLocationUnionAsAmazonS3LocationResponse(
        AmazonS3LocationResponse.fromMap(map),
      ),
    'AzureBlobFSLocation' =>
      IcebergDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(
        AzureBlobFSLocationResponse.fromMap(map),
      ),
    'AzureBlobStorageLocation' =>
      IcebergDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
        AzureBlobStorageLocationResponse.fromMap(map),
      ),
    'AzureDataLakeStoreLocation' =>
      IcebergDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
        AzureDataLakeStoreLocationResponse.fromMap(map),
      ),
    'AzureFileStorageLocation' =>
      IcebergDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
        AzureFileStorageLocationResponse.fromMap(map),
      ),
    'FileServerLocation' =>
      IcebergDatasetResponseLocationUnionAsFileServerLocationResponse(
        FileServerLocationResponse.fromMap(map),
      ),
    'FtpServerLocation' =>
      IcebergDatasetResponseLocationUnionAsFtpServerLocationResponse(
        FtpServerLocationResponse.fromMap(map),
      ),
    'GoogleCloudStorageLocation' =>
      IcebergDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
        GoogleCloudStorageLocationResponse.fromMap(map),
      ),
    'HdfsLocation' => IcebergDatasetResponseLocationUnionAsHdfsLocationResponse(
      HdfsLocationResponse.fromMap(map),
    ),
    'HttpServerLocation' =>
      IcebergDatasetResponseLocationUnionAsHttpServerLocationResponse(
        HttpServerLocationResponse.fromMap(map),
      ),
    'LakeHouseLocation' =>
      IcebergDatasetResponseLocationUnionAsLakeHouseLocationResponse(
        LakeHouseLocationResponse.fromMap(map),
      ),
    'OracleCloudStorageLocation' =>
      IcebergDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
        OracleCloudStorageLocationResponse.fromMap(map),
      ),
    'SftpLocation' => IcebergDatasetResponseLocationUnionAsSftpLocationResponse(
      SftpLocationResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown IcebergDatasetResponseLocationUnion discriminator',
    ),
  };
}

final class const IcebergDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
  final AmazonS3CompatibleLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsAmazonS3LocationResponse(
  final AmazonS3LocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Location',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(
  final AzureBlobFSLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
  final AzureBlobStorageLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
  final AzureDataLakeStoreLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
  final AzureFileStorageLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsFileServerLocationResponse(
  final FileServerLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsFtpServerLocationResponse(
  final FtpServerLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FtpServerLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
  final GoogleCloudStorageLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsHdfsLocationResponse(
  final HdfsLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsLocation', ...value.toMap()};
}

final class const IcebergDatasetResponseLocationUnionAsHttpServerLocationResponse(
  final HttpServerLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpServerLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsLakeHouseLocationResponse(
  final LakeHouseLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
  final OracleCloudStorageLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetResponseLocationUnionAsSftpLocationResponse(
  final SftpLocationResponse value,
) extends IcebergDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SftpLocation', ...value.toMap()};
}
