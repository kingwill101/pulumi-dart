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

/// Iceberg dataset.
class const IcebergDataset({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolder?>? folder,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedServiceName,

  /// The location of the iceberg storage. Setting a file name is not allowed for iceberg format.
  required final pulumi.Input<dynamic> location,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'Iceberg'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [location].
  pulumi.Output<IcebergDatasetLocationUnion> get locationValue =>
      pulumi.decodeUnionInput<IcebergDatasetLocationUnion>(
        location,
        IcebergDatasetLocationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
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
sealed class IcebergDatasetLocationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    IcebergDatasetLocationUnion item => item,
    AmazonS3CompatibleLocation item =>
      IcebergDatasetLocationUnionAsAmazonS3CompatibleLocation(item),
    AmazonS3Location item => IcebergDatasetLocationUnionAsAmazonS3Location(
      item,
    ),
    AzureBlobFSLocation item =>
      IcebergDatasetLocationUnionAsAzureBlobFSLocation(item),
    AzureBlobStorageLocation item =>
      IcebergDatasetLocationUnionAsAzureBlobStorageLocation(item),
    AzureDataLakeStoreLocation item =>
      IcebergDatasetLocationUnionAsAzureDataLakeStoreLocation(item),
    AzureFileStorageLocation item =>
      IcebergDatasetLocationUnionAsAzureFileStorageLocation(item),
    FileServerLocation item => IcebergDatasetLocationUnionAsFileServerLocation(
      item,
    ),
    FtpServerLocation item => IcebergDatasetLocationUnionAsFtpServerLocation(
      item,
    ),
    GoogleCloudStorageLocation item =>
      IcebergDatasetLocationUnionAsGoogleCloudStorageLocation(item),
    HdfsLocation item => IcebergDatasetLocationUnionAsHdfsLocation(item),
    HttpServerLocation item => IcebergDatasetLocationUnionAsHttpServerLocation(
      item,
    ),
    LakeHouseLocation item => IcebergDatasetLocationUnionAsLakeHouseLocation(
      item,
    ),
    OracleCloudStorageLocation item =>
      IcebergDatasetLocationUnionAsOracleCloudStorageLocation(item),
    SftpLocation item => IcebergDatasetLocationUnionAsSftpLocation(item),
    Map map => pulumi.decodeObject(map, IcebergDatasetLocationUnion.fromMap),
    _ => throw FormatException('Invalid IcebergDatasetLocationUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleLocation' =>
      IcebergDatasetLocationUnionAsAmazonS3CompatibleLocation(
        AmazonS3CompatibleLocation.fromMap(map),
      ),
    'AmazonS3Location' => IcebergDatasetLocationUnionAsAmazonS3Location(
      AmazonS3Location.fromMap(map),
    ),
    'AzureBlobFSLocation' => IcebergDatasetLocationUnionAsAzureBlobFSLocation(
      AzureBlobFSLocation.fromMap(map),
    ),
    'AzureBlobStorageLocation' =>
      IcebergDatasetLocationUnionAsAzureBlobStorageLocation(
        AzureBlobStorageLocation.fromMap(map),
      ),
    'AzureDataLakeStoreLocation' =>
      IcebergDatasetLocationUnionAsAzureDataLakeStoreLocation(
        AzureDataLakeStoreLocation.fromMap(map),
      ),
    'AzureFileStorageLocation' =>
      IcebergDatasetLocationUnionAsAzureFileStorageLocation(
        AzureFileStorageLocation.fromMap(map),
      ),
    'FileServerLocation' => IcebergDatasetLocationUnionAsFileServerLocation(
      FileServerLocation.fromMap(map),
    ),
    'FtpServerLocation' => IcebergDatasetLocationUnionAsFtpServerLocation(
      FtpServerLocation.fromMap(map),
    ),
    'GoogleCloudStorageLocation' =>
      IcebergDatasetLocationUnionAsGoogleCloudStorageLocation(
        GoogleCloudStorageLocation.fromMap(map),
      ),
    'HdfsLocation' => IcebergDatasetLocationUnionAsHdfsLocation(
      HdfsLocation.fromMap(map),
    ),
    'HttpServerLocation' => IcebergDatasetLocationUnionAsHttpServerLocation(
      HttpServerLocation.fromMap(map),
    ),
    'LakeHouseLocation' => IcebergDatasetLocationUnionAsLakeHouseLocation(
      LakeHouseLocation.fromMap(map),
    ),
    'OracleCloudStorageLocation' =>
      IcebergDatasetLocationUnionAsOracleCloudStorageLocation(
        OracleCloudStorageLocation.fromMap(map),
      ),
    'SftpLocation' => IcebergDatasetLocationUnionAsSftpLocation(
      SftpLocation.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown IcebergDatasetLocationUnion discriminator',
    ),
  };
}

final class const IcebergDatasetLocationUnionAsAmazonS3CompatibleLocation(
  final AmazonS3CompatibleLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsAmazonS3Location(
  final AmazonS3Location value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Location',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsAzureBlobFSLocation(
  final AzureBlobFSLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsAzureBlobStorageLocation(
  final AzureBlobStorageLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsAzureDataLakeStoreLocation(
  final AzureDataLakeStoreLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsAzureFileStorageLocation(
  final AzureFileStorageLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsFileServerLocation(
  final FileServerLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsFtpServerLocation(
  final FtpServerLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FtpServerLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsGoogleCloudStorageLocation(
  final GoogleCloudStorageLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsHdfsLocation(
  final HdfsLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsLocation', ...value.toMap()};
}

final class const IcebergDatasetLocationUnionAsHttpServerLocation(
  final HttpServerLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpServerLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsLakeHouseLocation(
  final LakeHouseLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsOracleCloudStorageLocation(
  final OracleCloudStorageLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const IcebergDatasetLocationUnionAsSftpLocation(
  final SftpLocation value,
) extends IcebergDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SftpLocation', ...value.toMap()};
}
