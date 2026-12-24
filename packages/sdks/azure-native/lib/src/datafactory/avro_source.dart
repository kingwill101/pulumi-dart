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
import 'sftp_read_settings.dart';

/// A copy activity Avro source.
class const AvroSource({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Avro store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy source type.
  /// Expected value is 'AvroSource'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<AvroSourceStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input => pulumi.decodeUnionInput<AvroSourceStoreSettingsUnion?>(
          input,
          (value) => value == null
              ? null
              : AvroSourceStoreSettingsUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'disableMetricsCollection': ?disableMetricsCollection,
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
sealed class AvroSourceStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AvroSourceStoreSettingsUnion item => item,
    AmazonS3CompatibleReadSettings item =>
      AvroSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(item),
    AmazonS3ReadSettings item =>
      AvroSourceStoreSettingsUnionAsAmazonS3ReadSettings(item),
    AzureBlobFSReadSettings item =>
      AvroSourceStoreSettingsUnionAsAzureBlobFSReadSettings(item),
    AzureBlobStorageReadSettings item =>
      AvroSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(item),
    AzureDataLakeStoreReadSettings item =>
      AvroSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(item),
    AzureFileStorageReadSettings item =>
      AvroSourceStoreSettingsUnionAsAzureFileStorageReadSettings(item),
    FileServerReadSettings item =>
      AvroSourceStoreSettingsUnionAsFileServerReadSettings(item),
    FtpReadSettings item => AvroSourceStoreSettingsUnionAsFtpReadSettings(item),
    GoogleCloudStorageReadSettings item =>
      AvroSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(item),
    HdfsReadSettings item => AvroSourceStoreSettingsUnionAsHdfsReadSettings(
      item,
    ),
    HttpReadSettings item => AvroSourceStoreSettingsUnionAsHttpReadSettings(
      item,
    ),
    LakeHouseReadSettings item =>
      AvroSourceStoreSettingsUnionAsLakeHouseReadSettings(item),
    OracleCloudStorageReadSettings item =>
      AvroSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(item),
    SftpReadSettings item => AvroSourceStoreSettingsUnionAsSftpReadSettings(
      item,
    ),
    Map map => pulumi.decodeObject(map, AvroSourceStoreSettingsUnion.fromMap),
    _ => throw FormatException('Invalid AvroSourceStoreSettingsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleReadSettings' =>
      AvroSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
        AmazonS3CompatibleReadSettings.fromMap(map),
      ),
    'AmazonS3ReadSettings' =>
      AvroSourceStoreSettingsUnionAsAmazonS3ReadSettings(
        AmazonS3ReadSettings.fromMap(map),
      ),
    'AzureBlobFSReadSettings' =>
      AvroSourceStoreSettingsUnionAsAzureBlobFSReadSettings(
        AzureBlobFSReadSettings.fromMap(map),
      ),
    'AzureBlobStorageReadSettings' =>
      AvroSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(
        AzureBlobStorageReadSettings.fromMap(map),
      ),
    'AzureDataLakeStoreReadSettings' =>
      AvroSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
        AzureDataLakeStoreReadSettings.fromMap(map),
      ),
    'AzureFileStorageReadSettings' =>
      AvroSourceStoreSettingsUnionAsAzureFileStorageReadSettings(
        AzureFileStorageReadSettings.fromMap(map),
      ),
    'FileServerReadSettings' =>
      AvroSourceStoreSettingsUnionAsFileServerReadSettings(
        FileServerReadSettings.fromMap(map),
      ),
    'FtpReadSettings' => AvroSourceStoreSettingsUnionAsFtpReadSettings(
      FtpReadSettings.fromMap(map),
    ),
    'GoogleCloudStorageReadSettings' =>
      AvroSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(
        GoogleCloudStorageReadSettings.fromMap(map),
      ),
    'HdfsReadSettings' => AvroSourceStoreSettingsUnionAsHdfsReadSettings(
      HdfsReadSettings.fromMap(map),
    ),
    'HttpReadSettings' => AvroSourceStoreSettingsUnionAsHttpReadSettings(
      HttpReadSettings.fromMap(map),
    ),
    'LakeHouseReadSettings' =>
      AvroSourceStoreSettingsUnionAsLakeHouseReadSettings(
        LakeHouseReadSettings.fromMap(map),
      ),
    'OracleCloudStorageReadSettings' =>
      AvroSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(
        OracleCloudStorageReadSettings.fromMap(map),
      ),
    'SftpReadSettings' => AvroSourceStoreSettingsUnionAsSftpReadSettings(
      SftpReadSettings.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AvroSourceStoreSettingsUnion discriminator',
    ),
  };
}

final class const AvroSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
  final AmazonS3CompatibleReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsAmazonS3ReadSettings(
  final AmazonS3ReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3ReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsAzureBlobFSReadSettings(
  final AzureBlobFSReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(
  final AzureBlobStorageReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
  final AzureDataLakeStoreReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsAzureFileStorageReadSettings(
  final AzureFileStorageReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsFileServerReadSettings(
  final FileServerReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsFtpReadSettings(
  final FtpReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpReadSettings', ...value.toMap()};
}

final class const AvroSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(
  final GoogleCloudStorageReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsHdfsReadSettings(
  final HdfsReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HdfsReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsHttpReadSettings(
  final HttpReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsLakeHouseReadSettings(
  final LakeHouseReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(
  final OracleCloudStorageReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceStoreSettingsUnionAsSftpReadSettings(
  final SftpReadSettings value,
) extends AvroSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpReadSettings',
    ...value.toMap(),
  };
}
