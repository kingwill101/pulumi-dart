import 'package:pulumi/pulumi.dart' as pulumi;

import 'activity_dependency.dart';
import 'activity_policy.dart';
import 'amazon_s3_compatible_read_settings.dart';
import 'amazon_s3_read_settings.dart';
import 'azure_blob_fsread_settings.dart';
import 'azure_blob_storage_read_settings.dart';
import 'azure_data_lake_store_read_settings.dart';
import 'azure_file_storage_read_settings.dart';
import 'binary_read_settings.dart';
import 'dataset_reference.dart';
import 'delimited_text_read_settings.dart';
import 'file_server_read_settings.dart';
import 'ftp_read_settings.dart';
import 'google_cloud_storage_read_settings.dart';
import 'hdfs_read_settings.dart';
import 'http_read_settings.dart';
import 'json_read_settings.dart';
import 'lake_house_read_settings.dart';
import 'linked_service_reference.dart';
import 'oracle_cloud_storage_read_settings.dart';
import 'parquet_read_settings.dart';
import 'sftp_read_settings.dart';
import 'user_property.dart';
import 'xml_read_settings.dart';

/// Activity to get metadata of dataset
class const GetMetadataActivity({
  /// GetMetadata activity dataset reference.
  required final pulumi.Input<DatasetReference> dataset,

  /// Activity depends on condition.
  final pulumi.Input<List<ActivityDependency>?>? dependsOn,

  /// Activity description.
  final pulumi.Input<String?>? description,

  /// Fields of metadata to get from dataset.
  final pulumi.Input<List<dynamic>?>? fieldList,

  /// GetMetadata activity format settings.
  final pulumi.Input<dynamic>? formatSettings,

  /// Linked service reference.
  final pulumi.Input<LinkedServiceReference?>? linkedServiceName,

  /// Activity name.
  required final pulumi.Input<String> name,

  /// Status result of the activity when the state is set to Inactive. This is an optional property and if not provided when the activity is inactive, the status will be Succeeded by default.
  final pulumi.Input<dynamic>? onInactiveMarkAs,

  /// Activity policy.
  final pulumi.Input<ActivityPolicy?>? policy,

  /// Activity state. This is an optional property and if not provided, the state will be Active by default.
  final pulumi.Input<dynamic>? state,

  /// GetMetadata activity store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Type of activity.
  /// Expected value is 'GetMetadata'.
  required final pulumi.Input<String> type,

  /// Activity user properties.
  final pulumi.Input<List<UserProperty>?>? userProperties,
}) {
  /// Typed view of [formatSettings].
  pulumi.Output<GetMetadataActivityFormatSettingsUnion?>?
  get formatSettingsValue => switch (formatSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<GetMetadataActivityFormatSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : GetMetadataActivityFormatSettingsUnion.fromValue(value),
      ),
  };

  /// Typed view of [storeSettings].
  pulumi.Output<GetMetadataActivityStoreSettingsUnion?>?
  get storeSettingsValue => switch (storeSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<GetMetadataActivityStoreSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : GetMetadataActivityStoreSettingsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataset':
          pulumi.Input.mapInputValue<DatasetReference, Map<String, dynamic>>(
            dataset,
            (value) => value.toMap(),
          ),
      'dependsOn':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActivityDependency>,
            List<Map<String, dynamic>>
          >(
            dependsOn,
            (value) =>
                pulumi.Input.encodeList<
                  ActivityDependency,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'description': ?description,
      'fieldList': ?fieldList,
      'formatSettings': ?formatSettings,
      'linkedServiceName':
          ?pulumi.Input.mapOptionalInputValue<
            LinkedServiceReference,
            Map<String, dynamic>
          >(linkedServiceName, (value) => value.toMap()),
      'name': name,
      'onInactiveMarkAs': ?onInactiveMarkAs,
      'policy':
          ?pulumi.Input.mapOptionalInputValue<
            ActivityPolicy,
            Map<String, dynamic>
          >(policy, (value) => value.toMap()),
      'state': ?state,
      'storeSettings': ?storeSettings,
      'type': type,
      'userProperties':
          ?pulumi.Input.mapOptionalInputValue<
            List<UserProperty>,
            List<Map<String, dynamic>>
          >(
            userProperties,
            (value) =>
                pulumi.Input.encodeList<UserProperty, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataset: pulumi.decodeObjectInput(
        map['dataset'],
        DatasetReference.fromMap,
      ),
      dependsOn: pulumi.decodeOptionalInput(
        map['dependsOn'],
        (value) => pulumi.decodeObjectList(value, ActivityDependency.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      fieldList: pulumi.decodeOptionalInput(
        map['fieldList'],
        (value) => pulumi.decodeList(value, (value) => value),
      ),
      formatSettings: pulumi.decodeOptionalInput(
        map['formatSettings'],
        (value) => value,
      ),
      linkedServiceName: pulumi.decodeOptionalObjectInput(
        map['linkedServiceName'],
        LinkedServiceReference.fromMap,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      onInactiveMarkAs: pulumi.decodeOptionalInput(
        map['onInactiveMarkAs'],
        (value) => value,
      ),
      policy: pulumi.decodeOptionalObjectInput(
        map['policy'],
        ActivityPolicy.fromMap,
      ),
      state: pulumi.decodeOptionalInput(map['state'], (value) => value),
      storeSettings: pulumi.decodeOptionalInput(
        map['storeSettings'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      userProperties: pulumi.decodeOptionalInput(
        map['userProperties'],
        (value) => pulumi.decodeObjectList(value, UserProperty.fromMap),
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class GetMetadataActivityFormatSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetMetadataActivityFormatSettingsUnion item => item,
    BinaryReadSettings item =>
      GetMetadataActivityFormatSettingsUnionAsBinaryReadSettings(item),
    DelimitedTextReadSettings item =>
      GetMetadataActivityFormatSettingsUnionAsDelimitedTextReadSettings(item),
    JsonReadSettings item =>
      GetMetadataActivityFormatSettingsUnionAsJsonReadSettings(item),
    ParquetReadSettings item =>
      GetMetadataActivityFormatSettingsUnionAsParquetReadSettings(item),
    XmlReadSettings item =>
      GetMetadataActivityFormatSettingsUnionAsXmlReadSettings(item),
    Map map => pulumi.decodeObject(
      map,
      GetMetadataActivityFormatSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetMetadataActivityFormatSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'BinaryReadSettings' =>
      GetMetadataActivityFormatSettingsUnionAsBinaryReadSettings(
        BinaryReadSettings.fromMap(map),
      ),
    'DelimitedTextReadSettings' =>
      GetMetadataActivityFormatSettingsUnionAsDelimitedTextReadSettings(
        DelimitedTextReadSettings.fromMap(map),
      ),
    'JsonReadSettings' =>
      GetMetadataActivityFormatSettingsUnionAsJsonReadSettings(
        JsonReadSettings.fromMap(map),
      ),
    'ParquetReadSettings' =>
      GetMetadataActivityFormatSettingsUnionAsParquetReadSettings(
        ParquetReadSettings.fromMap(map),
      ),
    'XmlReadSettings' =>
      GetMetadataActivityFormatSettingsUnionAsXmlReadSettings(
        XmlReadSettings.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetMetadataActivityFormatSettingsUnion discriminator',
    ),
  };
}

final class const GetMetadataActivityFormatSettingsUnionAsBinaryReadSettings(
  final BinaryReadSettings value,
) extends GetMetadataActivityFormatSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'BinaryReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityFormatSettingsUnionAsDelimitedTextReadSettings(
  final DelimitedTextReadSettings value,
) extends GetMetadataActivityFormatSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'DelimitedTextReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityFormatSettingsUnionAsJsonReadSettings(
  final JsonReadSettings value,
) extends GetMetadataActivityFormatSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'JsonReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityFormatSettingsUnionAsParquetReadSettings(
  final ParquetReadSettings value,
) extends GetMetadataActivityFormatSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ParquetReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityFormatSettingsUnionAsXmlReadSettings(
  final XmlReadSettings value,
) extends GetMetadataActivityFormatSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'XmlReadSettings', ...value.toMap()};
}

/// Typed variants selected by the 'type' wire property.
sealed class GetMetadataActivityStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    GetMetadataActivityStoreSettingsUnion item => item,
    AmazonS3CompatibleReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
        item,
      ),
    AmazonS3ReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsAmazonS3ReadSettings(item),
    AzureBlobFSReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsAzureBlobFSReadSettings(item),
    AzureBlobStorageReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsAzureBlobStorageReadSettings(item),
    AzureDataLakeStoreReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
        item,
      ),
    AzureFileStorageReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsAzureFileStorageReadSettings(item),
    FileServerReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsFileServerReadSettings(item),
    FtpReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsFtpReadSettings(item),
    GoogleCloudStorageReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsGoogleCloudStorageReadSettings(
        item,
      ),
    HdfsReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsHdfsReadSettings(item),
    HttpReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsHttpReadSettings(item),
    LakeHouseReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsLakeHouseReadSettings(item),
    OracleCloudStorageReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsOracleCloudStorageReadSettings(
        item,
      ),
    SftpReadSettings item =>
      GetMetadataActivityStoreSettingsUnionAsSftpReadSettings(item),
    Map map => pulumi.decodeObject(
      map,
      GetMetadataActivityStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid GetMetadataActivityStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
        AmazonS3CompatibleReadSettings.fromMap(map),
      ),
    'AmazonS3ReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsAmazonS3ReadSettings(
        AmazonS3ReadSettings.fromMap(map),
      ),
    'AzureBlobFSReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsAzureBlobFSReadSettings(
        AzureBlobFSReadSettings.fromMap(map),
      ),
    'AzureBlobStorageReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsAzureBlobStorageReadSettings(
        AzureBlobStorageReadSettings.fromMap(map),
      ),
    'AzureDataLakeStoreReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
        AzureDataLakeStoreReadSettings.fromMap(map),
      ),
    'AzureFileStorageReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsAzureFileStorageReadSettings(
        AzureFileStorageReadSettings.fromMap(map),
      ),
    'FileServerReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsFileServerReadSettings(
        FileServerReadSettings.fromMap(map),
      ),
    'FtpReadSettings' => GetMetadataActivityStoreSettingsUnionAsFtpReadSettings(
      FtpReadSettings.fromMap(map),
    ),
    'GoogleCloudStorageReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsGoogleCloudStorageReadSettings(
        GoogleCloudStorageReadSettings.fromMap(map),
      ),
    'HdfsReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsHdfsReadSettings(
        HdfsReadSettings.fromMap(map),
      ),
    'HttpReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsHttpReadSettings(
        HttpReadSettings.fromMap(map),
      ),
    'LakeHouseReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsLakeHouseReadSettings(
        LakeHouseReadSettings.fromMap(map),
      ),
    'OracleCloudStorageReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsOracleCloudStorageReadSettings(
        OracleCloudStorageReadSettings.fromMap(map),
      ),
    'SftpReadSettings' =>
      GetMetadataActivityStoreSettingsUnionAsSftpReadSettings(
        SftpReadSettings.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown GetMetadataActivityStoreSettingsUnion discriminator',
    ),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
  final AmazonS3CompatibleReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsAmazonS3ReadSettings(
  final AmazonS3ReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3ReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsAzureBlobFSReadSettings(
  final AzureBlobFSReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsAzureBlobStorageReadSettings(
  final AzureBlobStorageReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
  final AzureDataLakeStoreReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsAzureFileStorageReadSettings(
  final AzureFileStorageReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsFileServerReadSettings(
  final FileServerReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsFtpReadSettings(
  final FtpReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpReadSettings', ...value.toMap()};
}

final class const GetMetadataActivityStoreSettingsUnionAsGoogleCloudStorageReadSettings(
  final GoogleCloudStorageReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsHdfsReadSettings(
  final HdfsReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HdfsReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsHttpReadSettings(
  final HttpReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsLakeHouseReadSettings(
  final LakeHouseReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsOracleCloudStorageReadSettings(
  final OracleCloudStorageReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const GetMetadataActivityStoreSettingsUnionAsSftpReadSettings(
  final SftpReadSettings value,
) extends GetMetadataActivityStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpReadSettings',
    ...value.toMap(),
  };
}
