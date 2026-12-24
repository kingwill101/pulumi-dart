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

/// Binary dataset.
class const BinaryDataset({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compression method used for the binary dataset.
  final pulumi.Input<DatasetCompression?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolder?>? folder,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedServiceName,

  /// The location of the Binary storage.
  required final pulumi.Input<dynamic> location,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'Binary'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [location].
  pulumi.Output<BinaryDatasetLocationUnion> get locationValue =>
      pulumi.decodeUnionInput<BinaryDatasetLocationUnion>(
        location,
        BinaryDatasetLocationUnion.fromValue,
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
        DatasetCompression.fromMap,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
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
      parameters: pulumi.decodeOptionalInput(
        map['parameters'],
        (value) =>
            pulumi.decodeObjectMap(value, ParameterSpecification.fromMap),
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      structure: pulumi.decodeOptionalInput(map['structure'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class BinaryDatasetLocationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BinaryDatasetLocationUnion item => item,
    AmazonS3CompatibleLocation item =>
      BinaryDatasetLocationUnionAsAmazonS3CompatibleLocation(item),
    AmazonS3Location item => BinaryDatasetLocationUnionAsAmazonS3Location(item),
    AzureBlobFSLocation item => BinaryDatasetLocationUnionAsAzureBlobFSLocation(
      item,
    ),
    AzureBlobStorageLocation item =>
      BinaryDatasetLocationUnionAsAzureBlobStorageLocation(item),
    AzureDataLakeStoreLocation item =>
      BinaryDatasetLocationUnionAsAzureDataLakeStoreLocation(item),
    AzureFileStorageLocation item =>
      BinaryDatasetLocationUnionAsAzureFileStorageLocation(item),
    FileServerLocation item => BinaryDatasetLocationUnionAsFileServerLocation(
      item,
    ),
    FtpServerLocation item => BinaryDatasetLocationUnionAsFtpServerLocation(
      item,
    ),
    GoogleCloudStorageLocation item =>
      BinaryDatasetLocationUnionAsGoogleCloudStorageLocation(item),
    HdfsLocation item => BinaryDatasetLocationUnionAsHdfsLocation(item),
    HttpServerLocation item => BinaryDatasetLocationUnionAsHttpServerLocation(
      item,
    ),
    LakeHouseLocation item => BinaryDatasetLocationUnionAsLakeHouseLocation(
      item,
    ),
    OracleCloudStorageLocation item =>
      BinaryDatasetLocationUnionAsOracleCloudStorageLocation(item),
    SftpLocation item => BinaryDatasetLocationUnionAsSftpLocation(item),
    Map map => pulumi.decodeObject(map, BinaryDatasetLocationUnion.fromMap),
    _ => throw FormatException('Invalid BinaryDatasetLocationUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleLocation' =>
      BinaryDatasetLocationUnionAsAmazonS3CompatibleLocation(
        AmazonS3CompatibleLocation.fromMap(map),
      ),
    'AmazonS3Location' => BinaryDatasetLocationUnionAsAmazonS3Location(
      AmazonS3Location.fromMap(map),
    ),
    'AzureBlobFSLocation' => BinaryDatasetLocationUnionAsAzureBlobFSLocation(
      AzureBlobFSLocation.fromMap(map),
    ),
    'AzureBlobStorageLocation' =>
      BinaryDatasetLocationUnionAsAzureBlobStorageLocation(
        AzureBlobStorageLocation.fromMap(map),
      ),
    'AzureDataLakeStoreLocation' =>
      BinaryDatasetLocationUnionAsAzureDataLakeStoreLocation(
        AzureDataLakeStoreLocation.fromMap(map),
      ),
    'AzureFileStorageLocation' =>
      BinaryDatasetLocationUnionAsAzureFileStorageLocation(
        AzureFileStorageLocation.fromMap(map),
      ),
    'FileServerLocation' => BinaryDatasetLocationUnionAsFileServerLocation(
      FileServerLocation.fromMap(map),
    ),
    'FtpServerLocation' => BinaryDatasetLocationUnionAsFtpServerLocation(
      FtpServerLocation.fromMap(map),
    ),
    'GoogleCloudStorageLocation' =>
      BinaryDatasetLocationUnionAsGoogleCloudStorageLocation(
        GoogleCloudStorageLocation.fromMap(map),
      ),
    'HdfsLocation' => BinaryDatasetLocationUnionAsHdfsLocation(
      HdfsLocation.fromMap(map),
    ),
    'HttpServerLocation' => BinaryDatasetLocationUnionAsHttpServerLocation(
      HttpServerLocation.fromMap(map),
    ),
    'LakeHouseLocation' => BinaryDatasetLocationUnionAsLakeHouseLocation(
      LakeHouseLocation.fromMap(map),
    ),
    'OracleCloudStorageLocation' =>
      BinaryDatasetLocationUnionAsOracleCloudStorageLocation(
        OracleCloudStorageLocation.fromMap(map),
      ),
    'SftpLocation' => BinaryDatasetLocationUnionAsSftpLocation(
      SftpLocation.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown BinaryDatasetLocationUnion discriminator',
    ),
  };
}

final class const BinaryDatasetLocationUnionAsAmazonS3CompatibleLocation(
  final AmazonS3CompatibleLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsAmazonS3Location(
  final AmazonS3Location value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Location',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsAzureBlobFSLocation(
  final AzureBlobFSLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsAzureBlobStorageLocation(
  final AzureBlobStorageLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsAzureDataLakeStoreLocation(
  final AzureDataLakeStoreLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsAzureFileStorageLocation(
  final AzureFileStorageLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsFileServerLocation(
  final FileServerLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsFtpServerLocation(
  final FtpServerLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FtpServerLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsGoogleCloudStorageLocation(
  final GoogleCloudStorageLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsHdfsLocation(
  final HdfsLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsLocation', ...value.toMap()};
}

final class const BinaryDatasetLocationUnionAsHttpServerLocation(
  final HttpServerLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpServerLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsLakeHouseLocation(
  final LakeHouseLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsOracleCloudStorageLocation(
  final OracleCloudStorageLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const BinaryDatasetLocationUnionAsSftpLocation(
  final SftpLocation value,
) extends BinaryDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SftpLocation', ...value.toMap()};
}
