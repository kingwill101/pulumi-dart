import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_s3_compatible_read_settings.dart';
import 'amazon_s3_read_settings.dart';
import 'azure_blob_fsread_settings.dart';
import 'azure_blob_storage_read_settings.dart';
import 'azure_data_lake_store_read_settings.dart';
import 'azure_file_storage_read_settings.dart';
import 'delimited_text_read_settings.dart';
import 'file_server_read_settings.dart';
import 'ftp_read_settings.dart';
import 'google_cloud_storage_read_settings.dart';
import 'hdfs_read_settings.dart';
import 'http_read_settings.dart';
import 'lake_house_read_settings.dart';
import 'oracle_cloud_storage_read_settings.dart';
import 'sftp_read_settings.dart';

/// A copy activity DelimitedText source.
class const DelimitedTextSource({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// DelimitedText format settings.
  final pulumi.Input<DelimitedTextReadSettings?>? formatSettings,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// DelimitedText store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy source type.
  /// Expected value is 'DelimitedTextSource'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<DelimitedTextSourceStoreSettingsUnion?>?
  get storeSettingsValue => switch (storeSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<DelimitedTextSourceStoreSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : DelimitedTextSourceStoreSettingsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DelimitedTextReadSettings,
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
        DelimitedTextReadSettings.fromMap,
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
sealed class DelimitedTextSourceStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DelimitedTextSourceStoreSettingsUnion item => item,
    AmazonS3CompatibleReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
        item,
      ),
    AmazonS3ReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsAmazonS3ReadSettings(item),
    AzureBlobFSReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsAzureBlobFSReadSettings(item),
    AzureBlobStorageReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(item),
    AzureDataLakeStoreReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
        item,
      ),
    AzureFileStorageReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsAzureFileStorageReadSettings(item),
    FileServerReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsFileServerReadSettings(item),
    FtpReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsFtpReadSettings(item),
    GoogleCloudStorageReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(
        item,
      ),
    HdfsReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsHdfsReadSettings(item),
    HttpReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsHttpReadSettings(item),
    LakeHouseReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsLakeHouseReadSettings(item),
    OracleCloudStorageReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(
        item,
      ),
    SftpReadSettings item =>
      DelimitedTextSourceStoreSettingsUnionAsSftpReadSettings(item),
    Map map => pulumi.decodeObject(
      map,
      DelimitedTextSourceStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DelimitedTextSourceStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
        AmazonS3CompatibleReadSettings.fromMap(map),
      ),
    'AmazonS3ReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsAmazonS3ReadSettings(
        AmazonS3ReadSettings.fromMap(map),
      ),
    'AzureBlobFSReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsAzureBlobFSReadSettings(
        AzureBlobFSReadSettings.fromMap(map),
      ),
    'AzureBlobStorageReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(
        AzureBlobStorageReadSettings.fromMap(map),
      ),
    'AzureDataLakeStoreReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
        AzureDataLakeStoreReadSettings.fromMap(map),
      ),
    'AzureFileStorageReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsAzureFileStorageReadSettings(
        AzureFileStorageReadSettings.fromMap(map),
      ),
    'FileServerReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsFileServerReadSettings(
        FileServerReadSettings.fromMap(map),
      ),
    'FtpReadSettings' => DelimitedTextSourceStoreSettingsUnionAsFtpReadSettings(
      FtpReadSettings.fromMap(map),
    ),
    'GoogleCloudStorageReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(
        GoogleCloudStorageReadSettings.fromMap(map),
      ),
    'HdfsReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsHdfsReadSettings(
        HdfsReadSettings.fromMap(map),
      ),
    'HttpReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsHttpReadSettings(
        HttpReadSettings.fromMap(map),
      ),
    'LakeHouseReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsLakeHouseReadSettings(
        LakeHouseReadSettings.fromMap(map),
      ),
    'OracleCloudStorageReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(
        OracleCloudStorageReadSettings.fromMap(map),
      ),
    'SftpReadSettings' =>
      DelimitedTextSourceStoreSettingsUnionAsSftpReadSettings(
        SftpReadSettings.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DelimitedTextSourceStoreSettingsUnion discriminator',
    ),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
  final AmazonS3CompatibleReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsAmazonS3ReadSettings(
  final AmazonS3ReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3ReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsAzureBlobFSReadSettings(
  final AzureBlobFSReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(
  final AzureBlobStorageReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
  final AzureDataLakeStoreReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsAzureFileStorageReadSettings(
  final AzureFileStorageReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsFileServerReadSettings(
  final FileServerReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsFtpReadSettings(
  final FtpReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpReadSettings', ...value.toMap()};
}

final class const DelimitedTextSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(
  final GoogleCloudStorageReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsHdfsReadSettings(
  final HdfsReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HdfsReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsHttpReadSettings(
  final HttpReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsLakeHouseReadSettings(
  final LakeHouseReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(
  final OracleCloudStorageReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSourceStoreSettingsUnionAsSftpReadSettings(
  final SftpReadSettings value,
) extends DelimitedTextSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpReadSettings',
    ...value.toMap(),
  };
}
