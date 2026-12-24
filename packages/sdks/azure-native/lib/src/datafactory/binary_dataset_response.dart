import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_s3_compatible_location_response.dart';
import 'amazon_s3_location_response.dart';
import 'azure_blob_fslocation_response.dart';
import 'azure_blob_storage_location_response.dart';
import 'azure_data_lake_store_location_response.dart';
import 'azure_file_storage_location_response.dart';
import 'dataset_compression_response.dart';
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

/// Binary dataset.
class const BinaryDatasetResponse({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compression method used for the binary dataset.
  final pulumi.Input<DatasetCompressionResponse?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolderResponse?>? folder,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// The location of the Binary storage.
  required final pulumi.Input<dynamic> location,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'Binary'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [location].
  pulumi.Output<BinaryDatasetResponseLocationUnion> get locationValue =>
      pulumi.decodeUnionInput<BinaryDatasetResponseLocationUnion>(
        location,
        BinaryDatasetResponseLocationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'compression':
          ?pulumi.Input.mapOptionalInputValue<
            DatasetCompressionResponse,
            Map<String, dynamic>
          >(compression, (value) => value.toMap()),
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
      compression: pulumi.decodeOptionalObjectInput(
        map['compression'],
        DatasetCompressionResponse.fromMap,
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
sealed class BinaryDatasetResponseLocationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BinaryDatasetResponseLocationUnion item => item,
    AmazonS3CompatibleLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
        item,
      ),
    AmazonS3LocationResponse item =>
      BinaryDatasetResponseLocationUnionAsAmazonS3LocationResponse(item),
    AzureBlobFSLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(item),
    AzureBlobStorageLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
        item,
      ),
    AzureDataLakeStoreLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
        item,
      ),
    AzureFileStorageLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
        item,
      ),
    FileServerLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsFileServerLocationResponse(item),
    FtpServerLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsFtpServerLocationResponse(item),
    GoogleCloudStorageLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
        item,
      ),
    HdfsLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsHdfsLocationResponse(item),
    HttpServerLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsHttpServerLocationResponse(item),
    LakeHouseLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsLakeHouseLocationResponse(item),
    OracleCloudStorageLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
        item,
      ),
    SftpLocationResponse item =>
      BinaryDatasetResponseLocationUnionAsSftpLocationResponse(item),
    Map map => pulumi.decodeObject(
      map,
      BinaryDatasetResponseLocationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid BinaryDatasetResponseLocationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleLocation' =>
      BinaryDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
        AmazonS3CompatibleLocationResponse.fromMap(map),
      ),
    'AmazonS3Location' =>
      BinaryDatasetResponseLocationUnionAsAmazonS3LocationResponse(
        AmazonS3LocationResponse.fromMap(map),
      ),
    'AzureBlobFSLocation' =>
      BinaryDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(
        AzureBlobFSLocationResponse.fromMap(map),
      ),
    'AzureBlobStorageLocation' =>
      BinaryDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
        AzureBlobStorageLocationResponse.fromMap(map),
      ),
    'AzureDataLakeStoreLocation' =>
      BinaryDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
        AzureDataLakeStoreLocationResponse.fromMap(map),
      ),
    'AzureFileStorageLocation' =>
      BinaryDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
        AzureFileStorageLocationResponse.fromMap(map),
      ),
    'FileServerLocation' =>
      BinaryDatasetResponseLocationUnionAsFileServerLocationResponse(
        FileServerLocationResponse.fromMap(map),
      ),
    'FtpServerLocation' =>
      BinaryDatasetResponseLocationUnionAsFtpServerLocationResponse(
        FtpServerLocationResponse.fromMap(map),
      ),
    'GoogleCloudStorageLocation' =>
      BinaryDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
        GoogleCloudStorageLocationResponse.fromMap(map),
      ),
    'HdfsLocation' => BinaryDatasetResponseLocationUnionAsHdfsLocationResponse(
      HdfsLocationResponse.fromMap(map),
    ),
    'HttpServerLocation' =>
      BinaryDatasetResponseLocationUnionAsHttpServerLocationResponse(
        HttpServerLocationResponse.fromMap(map),
      ),
    'LakeHouseLocation' =>
      BinaryDatasetResponseLocationUnionAsLakeHouseLocationResponse(
        LakeHouseLocationResponse.fromMap(map),
      ),
    'OracleCloudStorageLocation' =>
      BinaryDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
        OracleCloudStorageLocationResponse.fromMap(map),
      ),
    'SftpLocation' => BinaryDatasetResponseLocationUnionAsSftpLocationResponse(
      SftpLocationResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown BinaryDatasetResponseLocationUnion discriminator',
    ),
  };
}

final class const BinaryDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
  final AmazonS3CompatibleLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsAmazonS3LocationResponse(
  final AmazonS3LocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Location',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(
  final AzureBlobFSLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
  final AzureBlobStorageLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
  final AzureDataLakeStoreLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
  final AzureFileStorageLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsFileServerLocationResponse(
  final FileServerLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsFtpServerLocationResponse(
  final FtpServerLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FtpServerLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
  final GoogleCloudStorageLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsHdfsLocationResponse(
  final HdfsLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsLocation', ...value.toMap()};
}

final class const BinaryDatasetResponseLocationUnionAsHttpServerLocationResponse(
  final HttpServerLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpServerLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsLakeHouseLocationResponse(
  final LakeHouseLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
  final OracleCloudStorageLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetResponseLocationUnionAsSftpLocationResponse(
  final SftpLocationResponse value,
) extends BinaryDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SftpLocation', ...value.toMap()};
}
