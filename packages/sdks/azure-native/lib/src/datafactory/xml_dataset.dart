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

/// Xml dataset.
class const XmlDataset({
  /// List of tags that can be used for describing the Dataset.
  final pulumi.Input<List<dynamic>?>? annotations,

  /// The data compression method used for the json dataset.
  final pulumi.Input<DatasetCompression?>? compression,

  /// Dataset description.
  final pulumi.Input<String?>? description,

  /// The code page name of the preferred encoding. If not specified, the default value is UTF-8, unless BOM denotes another Unicode encoding. Refer to the name column of the table in the following link to set supported values: https://msdn.microsoft.com/library/system.text.encoding.aspx. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? encodingName,

  /// The folder that this Dataset is in. If not specified, Dataset will appear at the root level.
  final pulumi.Input<DatasetFolder?>? folder,

  /// Linked service reference.
  required final pulumi.Input<LinkedServiceReference> linkedServiceName,

  /// The location of the json data storage.
  required final pulumi.Input<dynamic> location,

  /// The null value string. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? nullValue,

  /// Parameters for dataset.
  final pulumi.Input<Map<String, ParameterSpecification>?>? parameters,

  /// Columns that define the physical type schema of the dataset. Type: array (or Expression with resultType array), itemType: DatasetSchemaDataElement.
  final pulumi.Input<dynamic>? schema,

  /// Columns that define the structure of the dataset. Type: array (or Expression with resultType array), itemType: DatasetDataElement.
  final pulumi.Input<dynamic>? structure,

  /// Type of dataset.
  /// Expected value is 'Xml'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [location].
  pulumi.Output<XmlDatasetLocationUnion> get locationValue =>
      pulumi.decodeUnionInput<XmlDatasetLocationUnion>(
        location,
        XmlDatasetLocationUnion.fromValue,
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
      'encodingName': ?encodingName,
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
      encodingName: pulumi.decodeOptionalInput(
        map['encodingName'],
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
      schema: pulumi.decodeOptionalInput(map['schema'], (value) => value),
      structure: pulumi.decodeOptionalInput(map['structure'], (value) => value),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class XmlDatasetLocationUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    XmlDatasetLocationUnion item => item,
    AmazonS3CompatibleLocation item =>
      XmlDatasetLocationUnionAsAmazonS3CompatibleLocation(item),
    AmazonS3Location item => XmlDatasetLocationUnionAsAmazonS3Location(item),
    AzureBlobFSLocation item => XmlDatasetLocationUnionAsAzureBlobFSLocation(
      item,
    ),
    AzureBlobStorageLocation item =>
      XmlDatasetLocationUnionAsAzureBlobStorageLocation(item),
    AzureDataLakeStoreLocation item =>
      XmlDatasetLocationUnionAsAzureDataLakeStoreLocation(item),
    AzureFileStorageLocation item =>
      XmlDatasetLocationUnionAsAzureFileStorageLocation(item),
    FileServerLocation item => XmlDatasetLocationUnionAsFileServerLocation(
      item,
    ),
    FtpServerLocation item => XmlDatasetLocationUnionAsFtpServerLocation(item),
    GoogleCloudStorageLocation item =>
      XmlDatasetLocationUnionAsGoogleCloudStorageLocation(item),
    HdfsLocation item => XmlDatasetLocationUnionAsHdfsLocation(item),
    HttpServerLocation item => XmlDatasetLocationUnionAsHttpServerLocation(
      item,
    ),
    LakeHouseLocation item => XmlDatasetLocationUnionAsLakeHouseLocation(item),
    OracleCloudStorageLocation item =>
      XmlDatasetLocationUnionAsOracleCloudStorageLocation(item),
    SftpLocation item => XmlDatasetLocationUnionAsSftpLocation(item),
    Map map => pulumi.decodeObject(map, XmlDatasetLocationUnion.fromMap),
    _ => throw FormatException('Invalid XmlDatasetLocationUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleLocation' =>
      XmlDatasetLocationUnionAsAmazonS3CompatibleLocation(
        AmazonS3CompatibleLocation.fromMap(map),
      ),
    'AmazonS3Location' => XmlDatasetLocationUnionAsAmazonS3Location(
      AmazonS3Location.fromMap(map),
    ),
    'AzureBlobFSLocation' => XmlDatasetLocationUnionAsAzureBlobFSLocation(
      AzureBlobFSLocation.fromMap(map),
    ),
    'AzureBlobStorageLocation' =>
      XmlDatasetLocationUnionAsAzureBlobStorageLocation(
        AzureBlobStorageLocation.fromMap(map),
      ),
    'AzureDataLakeStoreLocation' =>
      XmlDatasetLocationUnionAsAzureDataLakeStoreLocation(
        AzureDataLakeStoreLocation.fromMap(map),
      ),
    'AzureFileStorageLocation' =>
      XmlDatasetLocationUnionAsAzureFileStorageLocation(
        AzureFileStorageLocation.fromMap(map),
      ),
    'FileServerLocation' => XmlDatasetLocationUnionAsFileServerLocation(
      FileServerLocation.fromMap(map),
    ),
    'FtpServerLocation' => XmlDatasetLocationUnionAsFtpServerLocation(
      FtpServerLocation.fromMap(map),
    ),
    'GoogleCloudStorageLocation' =>
      XmlDatasetLocationUnionAsGoogleCloudStorageLocation(
        GoogleCloudStorageLocation.fromMap(map),
      ),
    'HdfsLocation' => XmlDatasetLocationUnionAsHdfsLocation(
      HdfsLocation.fromMap(map),
    ),
    'HttpServerLocation' => XmlDatasetLocationUnionAsHttpServerLocation(
      HttpServerLocation.fromMap(map),
    ),
    'LakeHouseLocation' => XmlDatasetLocationUnionAsLakeHouseLocation(
      LakeHouseLocation.fromMap(map),
    ),
    'OracleCloudStorageLocation' =>
      XmlDatasetLocationUnionAsOracleCloudStorageLocation(
        OracleCloudStorageLocation.fromMap(map),
      ),
    'SftpLocation' => XmlDatasetLocationUnionAsSftpLocation(
      SftpLocation.fromMap(map),
    ),
    _ => throw FormatException('Unknown XmlDatasetLocationUnion discriminator'),
  };
}

final class const XmlDatasetLocationUnionAsAmazonS3CompatibleLocation(
  final AmazonS3CompatibleLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleLocation',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsAmazonS3Location(
  final AmazonS3Location value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3Location',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsAzureBlobFSLocation(
  final AzureBlobFSLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSLocation',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsAzureBlobStorageLocation(
  final AzureBlobStorageLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageLocation',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsAzureDataLakeStoreLocation(
  final AzureDataLakeStoreLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreLocation',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsAzureFileStorageLocation(
  final AzureFileStorageLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageLocation',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsFileServerLocation(
  final FileServerLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerLocation',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsFtpServerLocation(
  final FtpServerLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FtpServerLocation',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsGoogleCloudStorageLocation(
  final GoogleCloudStorageLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsHdfsLocation(
  final HdfsLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'HdfsLocation', ...value.toMap()};
}

final class const XmlDatasetLocationUnionAsHttpServerLocation(
  final HttpServerLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpServerLocation',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsLakeHouseLocation(
  final LakeHouseLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseLocation',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsOracleCloudStorageLocation(
  final OracleCloudStorageLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageLocation',
    ...value.toMap(),
  };
}

final class const XmlDatasetLocationUnionAsSftpLocation(
  final SftpLocation value,
) extends XmlDatasetLocationUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'SftpLocation', ...value.toMap()};
}
