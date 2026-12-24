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

/// Avro dataset.
class const AvroDataset({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data avroCompressionCodec. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? avroCompressionCodec,
  final pulumi.Input<int?>? avroCompressionLevel,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolder?>? folder,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedServiceName,

  /// The location of the avro storage.
  required final pulumi.Input<dynamic> location,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'Avro'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [location].
  pulumi.Output<AvroDatasetLocationUnion> get locationValue =>
      pulumi.decodeUnionInput<AvroDatasetLocationUnion>(
        location,
        AvroDatasetLocationUnion.fromValue,
      );

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'annotations': ?annotations,
      'avroCompressionCodec': ?avroCompressionCodec,
      'avroCompressionLevel': ?avroCompressionLevel,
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
      avroCompressionCodec: pulumi.decodeOptionalInput(
        map['avroCompressionCodec'],
        (value) => value,
      ),
      avroCompressionLevel: pulumi.decodeOptionalInput(
        map['avroCompressionLevel'],
        pulumi.decodeInt,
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
sealed class AvroDatasetLocationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AvroDatasetLocationUnion item => item,
    AmazonS3CompatibleLocation item =>
      AvroDatasetLocationUnionAsAmazonS3CompatibleLocation(item),
    AmazonS3Location item => AvroDatasetLocationUnionAsAmazonS3Location(item),
    AzureBlobFSLocation item => AvroDatasetLocationUnionAsAzureBlobFSLocation(
      item,
    ),
    AzureBlobStorageLocation item =>
      AvroDatasetLocationUnionAsAzureBlobStorageLocation(item),
    AzureDataLakeStoreLocation item =>
      AvroDatasetLocationUnionAsAzureDataLakeStoreLocation(item),
    AzureFileStorageLocation item =>
      AvroDatasetLocationUnionAsAzureFileStorageLocation(item),
    FileServerLocation item => AvroDatasetLocationUnionAsFileServerLocation(
      item,
    ),
    FtpServerLocation item => AvroDatasetLocationUnionAsFtpServerLocation(item),
    GoogleCloudStorageLocation item =>
      AvroDatasetLocationUnionAsGoogleCloudStorageLocation(item),
    HdfsLocation item => AvroDatasetLocationUnionAsHdfsLocation(item),
    HttpServerLocation item => AvroDatasetLocationUnionAsHttpServerLocation(
      item,
    ),
    LakeHouseLocation item => AvroDatasetLocationUnionAsLakeHouseLocation(item),
    OracleCloudStorageLocation item =>
      AvroDatasetLocationUnionAsOracleCloudStorageLocation(item),
    SftpLocation item => AvroDatasetLocationUnionAsSftpLocation(item),
    Map map => pulumi.decodeObject(map, AvroDatasetLocationUnion.fromMap),
    _ => throw FormatException('Invalid AvroDatasetLocationUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleLocation' =>
      AvroDatasetLocationUnionAsAmazonS3CompatibleLocation(
        AmazonS3CompatibleLocation.fromMap(map),
      ),
    'AmazonS3Location' => AvroDatasetLocationUnionAsAmazonS3Location(
      AmazonS3Location.fromMap(map),
    ),
    'AzureBlobFSLocation' => AvroDatasetLocationUnionAsAzureBlobFSLocation(
      AzureBlobFSLocation.fromMap(map),
    ),
    'AzureBlobStorageLocation' =>
      AvroDatasetLocationUnionAsAzureBlobStorageLocation(
        AzureBlobStorageLocation.fromMap(map),
      ),
    'AzureDataLakeStoreLocation' =>
      AvroDatasetLocationUnionAsAzureDataLakeStoreLocation(
        AzureDataLakeStoreLocation.fromMap(map),
      ),
    'AzureFileStorageLocation' =>
      AvroDatasetLocationUnionAsAzureFileStorageLocation(
        AzureFileStorageLocation.fromMap(map),
      ),
    'FileServerLocation' => AvroDatasetLocationUnionAsFileServerLocation(
      FileServerLocation.fromMap(map),
    ),
    'FtpServerLocation' => AvroDatasetLocationUnionAsFtpServerLocation(
      FtpServerLocation.fromMap(map),
    ),
    'GoogleCloudStorageLocation' =>
      AvroDatasetLocationUnionAsGoogleCloudStorageLocation(
        GoogleCloudStorageLocation.fromMap(map),
      ),
    'HdfsLocation' => AvroDatasetLocationUnionAsHdfsLocation(
      HdfsLocation.fromMap(map),
    ),
    'HttpServerLocation' => AvroDatasetLocationUnionAsHttpServerLocation(
      HttpServerLocation.fromMap(map),
    ),
    'LakeHouseLocation' => AvroDatasetLocationUnionAsLakeHouseLocation(
      LakeHouseLocation.fromMap(map),
    ),
    'OracleCloudStorageLocation' =>
      AvroDatasetLocationUnionAsOracleCloudStorageLocation(
        OracleCloudStorageLocation.fromMap(map),
      ),
    'SftpLocation' => AvroDatasetLocationUnionAsSftpLocation(
      SftpLocation.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AvroDatasetLocationUnion discriminator',
    ),
  };
}

final class const AvroDatasetLocationUnionAsAmazonS3CompatibleLocation(
  final AmazonS3CompatibleLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleLocation',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsAmazonS3Location(
  final AmazonS3Location value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Location',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsAzureBlobFSLocation(
  final AzureBlobFSLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSLocation',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsAzureBlobStorageLocation(
  final AzureBlobStorageLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageLocation',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsAzureDataLakeStoreLocation(
  final AzureDataLakeStoreLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreLocation',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsAzureFileStorageLocation(
  final AzureFileStorageLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageLocation',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsFileServerLocation(
  final FileServerLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerLocation',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsFtpServerLocation(
  final FtpServerLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FtpServerLocation',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsGoogleCloudStorageLocation(
  final GoogleCloudStorageLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsHdfsLocation(
  final HdfsLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsLocation', ...value.toMap()};
}

final class const AvroDatasetLocationUnionAsHttpServerLocation(
  final HttpServerLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpServerLocation',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsLakeHouseLocation(
  final LakeHouseLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseLocation',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsOracleCloudStorageLocation(
  final OracleCloudStorageLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const AvroDatasetLocationUnionAsSftpLocation(
  final SftpLocation value,
) extends AvroDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SftpLocation', ...value.toMap()};
}
