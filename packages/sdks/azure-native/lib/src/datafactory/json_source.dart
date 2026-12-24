import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_s3_compatible_read_settings.dart';
import 'amazon_s3_read_settings.dart';
import 'azure_blob_fsread_settings.dart';
import 'azure_blob_storage_read_settings.dart';
import 'azure_data_lake_store_read_settings.dart';
import 'azure_file_storage_read_settings.dart';
import 'file_server_read_settings.dart';
import 'ftp_read_settings.dart';
import 'google_cloud_storage_read_settings.dart';
import 'hdfs_read_settings.dart';
import 'http_read_settings.dart';
import 'json_read_settings.dart';
import 'lake_house_read_settings.dart';
import 'oracle_cloud_storage_read_settings.dart';
import 'sftp_read_settings.dart';

/// A copy activity Json source.
class const JsonSource({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Json format settings.
  final pulumi.Input<JsonReadSettings?>? formatSettings,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Json store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy source type.
  /// Expected value is 'JsonSource'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<JsonSourceStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input => pulumi.decodeUnionInput<JsonSourceStoreSettingsUnion?>(
          input,
          (value) => value == null
              ? null
              : JsonSourceStoreSettingsUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            JsonReadSettings,
            Map<String, dynamic>
          >(formatSettings, (value) => value.toMap()),
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'sourceRetryCount': ?sourceRetryCount,
      'sourceRetryWait': ?sourceRetryWait,
      'storeSettings': ?storeSettings,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      additionalColumns: pulumi.decodeOptionalInput(
        map['additionalColumns'],
        (value) => value,
      ),
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      formatSettings: pulumi.decodeOptionalObjectInput(
        map['formatSettings'],
        JsonReadSettings.fromMap,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      sourceRetryCount: pulumi.decodeOptionalInput(
        map['sourceRetryCount'],
        (value) => value,
      ),
      sourceRetryWait: pulumi.decodeOptionalInput(
        map['sourceRetryWait'],
        (value) => value,
      ),
      storeSettings: pulumi.decodeOptionalInput(
        map['storeSettings'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class JsonSourceStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JsonSourceStoreSettingsUnion item => item,
    AmazonS3CompatibleReadSettings item =>
      JsonSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(item),
    AmazonS3ReadSettings item =>
      JsonSourceStoreSettingsUnionAsAmazonS3ReadSettings(item),
    AzureBlobFSReadSettings item =>
      JsonSourceStoreSettingsUnionAsAzureBlobFSReadSettings(item),
    AzureBlobStorageReadSettings item =>
      JsonSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(item),
    AzureDataLakeStoreReadSettings item =>
      JsonSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(item),
    AzureFileStorageReadSettings item =>
      JsonSourceStoreSettingsUnionAsAzureFileStorageReadSettings(item),
    FileServerReadSettings item =>
      JsonSourceStoreSettingsUnionAsFileServerReadSettings(item),
    FtpReadSettings item => JsonSourceStoreSettingsUnionAsFtpReadSettings(item),
    GoogleCloudStorageReadSettings item =>
      JsonSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(item),
    HdfsReadSettings item => JsonSourceStoreSettingsUnionAsHdfsReadSettings(
      item,
    ),
    HttpReadSettings item => JsonSourceStoreSettingsUnionAsHttpReadSettings(
      item,
    ),
    LakeHouseReadSettings item =>
      JsonSourceStoreSettingsUnionAsLakeHouseReadSettings(item),
    OracleCloudStorageReadSettings item =>
      JsonSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(item),
    SftpReadSettings item => JsonSourceStoreSettingsUnionAsSftpReadSettings(
      item,
    ),
    Map map => pulumi.decodeObject(map, JsonSourceStoreSettingsUnion.fromMap),
    _ => throw FormatException('Invalid JsonSourceStoreSettingsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleReadSettings' =>
      JsonSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
        AmazonS3CompatibleReadSettings.fromMap(map),
      ),
    'AmazonS3ReadSettings' =>
      JsonSourceStoreSettingsUnionAsAmazonS3ReadSettings(
        AmazonS3ReadSettings.fromMap(map),
      ),
    'AzureBlobFSReadSettings' =>
      JsonSourceStoreSettingsUnionAsAzureBlobFSReadSettings(
        AzureBlobFSReadSettings.fromMap(map),
      ),
    'AzureBlobStorageReadSettings' =>
      JsonSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(
        AzureBlobStorageReadSettings.fromMap(map),
      ),
    'AzureDataLakeStoreReadSettings' =>
      JsonSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
        AzureDataLakeStoreReadSettings.fromMap(map),
      ),
    'AzureFileStorageReadSettings' =>
      JsonSourceStoreSettingsUnionAsAzureFileStorageReadSettings(
        AzureFileStorageReadSettings.fromMap(map),
      ),
    'FileServerReadSettings' =>
      JsonSourceStoreSettingsUnionAsFileServerReadSettings(
        FileServerReadSettings.fromMap(map),
      ),
    'FtpReadSettings' => JsonSourceStoreSettingsUnionAsFtpReadSettings(
      FtpReadSettings.fromMap(map),
    ),
    'GoogleCloudStorageReadSettings' =>
      JsonSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(
        GoogleCloudStorageReadSettings.fromMap(map),
      ),
    'HdfsReadSettings' => JsonSourceStoreSettingsUnionAsHdfsReadSettings(
      HdfsReadSettings.fromMap(map),
    ),
    'HttpReadSettings' => JsonSourceStoreSettingsUnionAsHttpReadSettings(
      HttpReadSettings.fromMap(map),
    ),
    'LakeHouseReadSettings' =>
      JsonSourceStoreSettingsUnionAsLakeHouseReadSettings(
        LakeHouseReadSettings.fromMap(map),
      ),
    'OracleCloudStorageReadSettings' =>
      JsonSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(
        OracleCloudStorageReadSettings.fromMap(map),
      ),
    'SftpReadSettings' => JsonSourceStoreSettingsUnionAsSftpReadSettings(
      SftpReadSettings.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown JsonSourceStoreSettingsUnion discriminator',
    ),
  };
}

final class const JsonSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
  final AmazonS3CompatibleReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsAmazonS3ReadSettings(
  final AmazonS3ReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3ReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsAzureBlobFSReadSettings(
  final AzureBlobFSReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(
  final AzureBlobStorageReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
  final AzureDataLakeStoreReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsAzureFileStorageReadSettings(
  final AzureFileStorageReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsFileServerReadSettings(
  final FileServerReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsFtpReadSettings(
  final FtpReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpReadSettings', ...value.toMap()};
}

final class const JsonSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(
  final GoogleCloudStorageReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsHdfsReadSettings(
  final HdfsReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HdfsReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsHttpReadSettings(
  final HttpReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsLakeHouseReadSettings(
  final LakeHouseReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(
  final OracleCloudStorageReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceStoreSettingsUnionAsSftpReadSettings(
  final SftpReadSettings value,
) extends JsonSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpReadSettings',
    ...value.toMap(),
  };
}
