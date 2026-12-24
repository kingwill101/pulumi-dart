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
import 'lake_house_read_settings.dart';
import 'oracle_cloud_storage_read_settings.dart';
import 'parquet_read_settings.dart';
import 'sftp_read_settings.dart';

/// A copy activity Parquet source.
class const ParquetSource({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Parquet format settings.
  final pulumi.Input<ParquetReadSettings?>? formatSettings,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Parquet store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy source type.
  /// Expected value is 'ParquetSource'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<ParquetSourceStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<ParquetSourceStoreSettingsUnion?>(
            input,
            (value) => value == null
                ? null
                : ParquetSourceStoreSettingsUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ParquetReadSettings,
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
        ParquetReadSettings.fromMap,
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
sealed class ParquetSourceStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ParquetSourceStoreSettingsUnion item => item,
    AmazonS3CompatibleReadSettings item =>
      ParquetSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(item),
    AmazonS3ReadSettings item =>
      ParquetSourceStoreSettingsUnionAsAmazonS3ReadSettings(item),
    AzureBlobFSReadSettings item =>
      ParquetSourceStoreSettingsUnionAsAzureBlobFSReadSettings(item),
    AzureBlobStorageReadSettings item =>
      ParquetSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(item),
    AzureDataLakeStoreReadSettings item =>
      ParquetSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(item),
    AzureFileStorageReadSettings item =>
      ParquetSourceStoreSettingsUnionAsAzureFileStorageReadSettings(item),
    FileServerReadSettings item =>
      ParquetSourceStoreSettingsUnionAsFileServerReadSettings(item),
    FtpReadSettings item => ParquetSourceStoreSettingsUnionAsFtpReadSettings(
      item,
    ),
    GoogleCloudStorageReadSettings item =>
      ParquetSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(item),
    HdfsReadSettings item => ParquetSourceStoreSettingsUnionAsHdfsReadSettings(
      item,
    ),
    HttpReadSettings item => ParquetSourceStoreSettingsUnionAsHttpReadSettings(
      item,
    ),
    LakeHouseReadSettings item =>
      ParquetSourceStoreSettingsUnionAsLakeHouseReadSettings(item),
    OracleCloudStorageReadSettings item =>
      ParquetSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(item),
    SftpReadSettings item => ParquetSourceStoreSettingsUnionAsSftpReadSettings(
      item,
    ),
    Map map => pulumi.decodeObject(
      map,
      ParquetSourceStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException('Invalid ParquetSourceStoreSettingsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleReadSettings' =>
      ParquetSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
        AmazonS3CompatibleReadSettings.fromMap(map),
      ),
    'AmazonS3ReadSettings' =>
      ParquetSourceStoreSettingsUnionAsAmazonS3ReadSettings(
        AmazonS3ReadSettings.fromMap(map),
      ),
    'AzureBlobFSReadSettings' =>
      ParquetSourceStoreSettingsUnionAsAzureBlobFSReadSettings(
        AzureBlobFSReadSettings.fromMap(map),
      ),
    'AzureBlobStorageReadSettings' =>
      ParquetSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(
        AzureBlobStorageReadSettings.fromMap(map),
      ),
    'AzureDataLakeStoreReadSettings' =>
      ParquetSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
        AzureDataLakeStoreReadSettings.fromMap(map),
      ),
    'AzureFileStorageReadSettings' =>
      ParquetSourceStoreSettingsUnionAsAzureFileStorageReadSettings(
        AzureFileStorageReadSettings.fromMap(map),
      ),
    'FileServerReadSettings' =>
      ParquetSourceStoreSettingsUnionAsFileServerReadSettings(
        FileServerReadSettings.fromMap(map),
      ),
    'FtpReadSettings' => ParquetSourceStoreSettingsUnionAsFtpReadSettings(
      FtpReadSettings.fromMap(map),
    ),
    'GoogleCloudStorageReadSettings' =>
      ParquetSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(
        GoogleCloudStorageReadSettings.fromMap(map),
      ),
    'HdfsReadSettings' => ParquetSourceStoreSettingsUnionAsHdfsReadSettings(
      HdfsReadSettings.fromMap(map),
    ),
    'HttpReadSettings' => ParquetSourceStoreSettingsUnionAsHttpReadSettings(
      HttpReadSettings.fromMap(map),
    ),
    'LakeHouseReadSettings' =>
      ParquetSourceStoreSettingsUnionAsLakeHouseReadSettings(
        LakeHouseReadSettings.fromMap(map),
      ),
    'OracleCloudStorageReadSettings' =>
      ParquetSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(
        OracleCloudStorageReadSettings.fromMap(map),
      ),
    'SftpReadSettings' => ParquetSourceStoreSettingsUnionAsSftpReadSettings(
      SftpReadSettings.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown ParquetSourceStoreSettingsUnion discriminator',
    ),
  };
}

final class const ParquetSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
  final AmazonS3CompatibleReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsAmazonS3ReadSettings(
  final AmazonS3ReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3ReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsAzureBlobFSReadSettings(
  final AzureBlobFSReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(
  final AzureBlobStorageReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
  final AzureDataLakeStoreReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsAzureFileStorageReadSettings(
  final AzureFileStorageReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsFileServerReadSettings(
  final FileServerReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsFtpReadSettings(
  final FtpReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpReadSettings', ...value.toMap()};
}

final class const ParquetSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(
  final GoogleCloudStorageReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsHdfsReadSettings(
  final HdfsReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HdfsReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsHttpReadSettings(
  final HttpReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsLakeHouseReadSettings(
  final LakeHouseReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(
  final OracleCloudStorageReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetSourceStoreSettingsUnionAsSftpReadSettings(
  final SftpReadSettings value,
) extends ParquetSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpReadSettings',
    ...value.toMap(),
  };
}
