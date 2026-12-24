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

/// Json dataset.
class const JsonDatasetResponse({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compression method used for the json dataset.
  final pulumi.Input<DatasetCompressionResponse?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The code page name of the preferred encoding. If not specified, the default value is UTF-8, unless BOM denotes another Unicode encoding. Refer to the name column of the table in the following link to set supported values: https://msdn.microsoft.com/library/system.text.encoding.aspx. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? encodingName,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolderResponse?>? folder,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReferenceResponse> linkedServiceName,

  /// The location of the json data storage.
  required final pulumi.Input<dynamic> location,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecificationResponse>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'Json'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [location].
  pulumi.Output<JsonDatasetResponseLocationUnion> get locationValue =>
      pulumi.decodeUnionInput<JsonDatasetResponseLocationUnion>(
        location,
        JsonDatasetResponseLocationUnion.fromValue,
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
      'encodingName': ?encodingName,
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
      encodingName: pulumi.decodeOptionalInput(
        map['encodingName'],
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
sealed class JsonDatasetResponseLocationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JsonDatasetResponseLocationUnion item => item,
    AmazonS3CompatibleLocationResponse item =>
      JsonDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
        item,
      ),
    AmazonS3LocationResponse item =>
      JsonDatasetResponseLocationUnionAsAmazonS3LocationResponse(item),
    AzureBlobFSLocationResponse item =>
      JsonDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(item),
    AzureBlobStorageLocationResponse item =>
      JsonDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(item),
    AzureDataLakeStoreLocationResponse item =>
      JsonDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
        item,
      ),
    AzureFileStorageLocationResponse item =>
      JsonDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(item),
    FileServerLocationResponse item =>
      JsonDatasetResponseLocationUnionAsFileServerLocationResponse(item),
    FtpServerLocationResponse item =>
      JsonDatasetResponseLocationUnionAsFtpServerLocationResponse(item),
    GoogleCloudStorageLocationResponse item =>
      JsonDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
        item,
      ),
    HdfsLocationResponse item =>
      JsonDatasetResponseLocationUnionAsHdfsLocationResponse(item),
    HttpServerLocationResponse item =>
      JsonDatasetResponseLocationUnionAsHttpServerLocationResponse(item),
    LakeHouseLocationResponse item =>
      JsonDatasetResponseLocationUnionAsLakeHouseLocationResponse(item),
    OracleCloudStorageLocationResponse item =>
      JsonDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
        item,
      ),
    SftpLocationResponse item =>
      JsonDatasetResponseLocationUnionAsSftpLocationResponse(item),
    Map map => pulumi.decodeObject(
      map,
      JsonDatasetResponseLocationUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid JsonDatasetResponseLocationUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleLocation' =>
      JsonDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
        AmazonS3CompatibleLocationResponse.fromMap(map),
      ),
    'AmazonS3Location' =>
      JsonDatasetResponseLocationUnionAsAmazonS3LocationResponse(
        AmazonS3LocationResponse.fromMap(map),
      ),
    'AzureBlobFSLocation' =>
      JsonDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(
        AzureBlobFSLocationResponse.fromMap(map),
      ),
    'AzureBlobStorageLocation' =>
      JsonDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
        AzureBlobStorageLocationResponse.fromMap(map),
      ),
    'AzureDataLakeStoreLocation' =>
      JsonDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
        AzureDataLakeStoreLocationResponse.fromMap(map),
      ),
    'AzureFileStorageLocation' =>
      JsonDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
        AzureFileStorageLocationResponse.fromMap(map),
      ),
    'FileServerLocation' =>
      JsonDatasetResponseLocationUnionAsFileServerLocationResponse(
        FileServerLocationResponse.fromMap(map),
      ),
    'FtpServerLocation' =>
      JsonDatasetResponseLocationUnionAsFtpServerLocationResponse(
        FtpServerLocationResponse.fromMap(map),
      ),
    'GoogleCloudStorageLocation' =>
      JsonDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
        GoogleCloudStorageLocationResponse.fromMap(map),
      ),
    'HdfsLocation' => JsonDatasetResponseLocationUnionAsHdfsLocationResponse(
      HdfsLocationResponse.fromMap(map),
    ),
    'HttpServerLocation' =>
      JsonDatasetResponseLocationUnionAsHttpServerLocationResponse(
        HttpServerLocationResponse.fromMap(map),
      ),
    'LakeHouseLocation' =>
      JsonDatasetResponseLocationUnionAsLakeHouseLocationResponse(
        LakeHouseLocationResponse.fromMap(map),
      ),
    'OracleCloudStorageLocation' =>
      JsonDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
        OracleCloudStorageLocationResponse.fromMap(map),
      ),
    'SftpLocation' => JsonDatasetResponseLocationUnionAsSftpLocationResponse(
      SftpLocationResponse.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown JsonDatasetResponseLocationUnion discriminator',
    ),
  };
}

final class const JsonDatasetResponseLocationUnionAsAmazonS3CompatibleLocationResponse(
  final AmazonS3CompatibleLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleLocation',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsAmazonS3LocationResponse(
  final AmazonS3LocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Location',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsAzureBlobFSLocationResponse(
  final AzureBlobFSLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSLocation',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsAzureBlobStorageLocationResponse(
  final AzureBlobStorageLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageLocation',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsAzureDataLakeStoreLocationResponse(
  final AzureDataLakeStoreLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreLocation',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsAzureFileStorageLocationResponse(
  final AzureFileStorageLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageLocation',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsFileServerLocationResponse(
  final FileServerLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerLocation',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsFtpServerLocationResponse(
  final FtpServerLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FtpServerLocation',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsGoogleCloudStorageLocationResponse(
  final GoogleCloudStorageLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsHdfsLocationResponse(
  final HdfsLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsLocation', ...value.toMap()};
}

final class const JsonDatasetResponseLocationUnionAsHttpServerLocationResponse(
  final HttpServerLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpServerLocation',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsLakeHouseLocationResponse(
  final LakeHouseLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseLocation',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsOracleCloudStorageLocationResponse(
  final OracleCloudStorageLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const JsonDatasetResponseLocationUnionAsSftpLocationResponse(
  final SftpLocationResponse value,
) extends JsonDatasetResponseLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SftpLocation', ...value.toMap()};
}
