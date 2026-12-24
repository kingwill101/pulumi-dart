import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_s3_compatible_read_settings_response.dart';
import 'amazon_s3_read_settings_response.dart';
import 'azure_blob_fsread_settings_response.dart';
import 'azure_blob_storage_read_settings_response.dart';
import 'azure_data_lake_store_read_settings_response.dart';
import 'azure_file_storage_read_settings_response.dart';
import 'file_server_read_settings_response.dart';
import 'ftp_read_settings_response.dart';
import 'google_cloud_storage_read_settings_response.dart';
import 'hdfs_read_settings_response.dart';
import 'http_read_settings_response.dart';
import 'lake_house_read_settings_response.dart';
import 'oracle_cloud_storage_read_settings_response.dart';
import 'sftp_read_settings_response.dart';

/// A copy activity ORC source.
class const OrcSourceResponse({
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

  /// ORC store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy source type.
  /// Expected value is 'OrcSource'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<OrcSourceResponseStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<OrcSourceResponseStoreSettingsUnion?>(
            input,
            (value) => value == null
                ? null
                : OrcSourceResponseStoreSettingsUnion.fromValue(value),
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
sealed class OrcSourceResponseStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OrcSourceResponseStoreSettingsUnion item => item,
    AmazonS3CompatibleReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
        item,
      ),
    AmazonS3ReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(item),
    AzureBlobFSReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
        item,
      ),
    AzureBlobStorageReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
        item,
      ),
    AzureDataLakeStoreReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
        item,
      ),
    AzureFileStorageReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
        item,
      ),
    FileServerReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(item),
    FtpReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(item),
    GoogleCloudStorageReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
        item,
      ),
    HdfsReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(item),
    HttpReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(item),
    LakeHouseReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(item),
    OracleCloudStorageReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
        item,
      ),
    SftpReadSettingsResponse item =>
      OrcSourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(item),
    Map map => pulumi.decodeObject(
      map,
      OrcSourceResponseStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid OrcSourceResponseStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
        AmazonS3CompatibleReadSettingsResponse.fromMap(map),
      ),
    'AmazonS3ReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
        AmazonS3ReadSettingsResponse.fromMap(map),
      ),
    'AzureBlobFSReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
        AzureBlobFSReadSettingsResponse.fromMap(map),
      ),
    'AzureBlobStorageReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
        AzureBlobStorageReadSettingsResponse.fromMap(map),
      ),
    'AzureDataLakeStoreReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
        AzureDataLakeStoreReadSettingsResponse.fromMap(map),
      ),
    'AzureFileStorageReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
        AzureFileStorageReadSettingsResponse.fromMap(map),
      ),
    'FileServerReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
        FileServerReadSettingsResponse.fromMap(map),
      ),
    'FtpReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(
        FtpReadSettingsResponse.fromMap(map),
      ),
    'GoogleCloudStorageReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
        GoogleCloudStorageReadSettingsResponse.fromMap(map),
      ),
    'HdfsReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(
        HdfsReadSettingsResponse.fromMap(map),
      ),
    'HttpReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(
        HttpReadSettingsResponse.fromMap(map),
      ),
    'LakeHouseReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
        LakeHouseReadSettingsResponse.fromMap(map),
      ),
    'OracleCloudStorageReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
        OracleCloudStorageReadSettingsResponse.fromMap(map),
      ),
    'SftpReadSettings' =>
      OrcSourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(
        SftpReadSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown OrcSourceResponseStoreSettingsUnion discriminator',
    ),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
  final AmazonS3CompatibleReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
  final AmazonS3ReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3ReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
  final AzureBlobFSReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
  final AzureBlobStorageReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
  final AzureDataLakeStoreReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
  final AzureFileStorageReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
  final FileServerReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(
  final FtpReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpReadSettings', ...value.toMap()};
}

final class const OrcSourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
  final GoogleCloudStorageReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(
  final HdfsReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HdfsReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(
  final HttpReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
  final LakeHouseReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
  final OracleCloudStorageReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const OrcSourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(
  final SftpReadSettingsResponse value,
) extends OrcSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpReadSettings',
    ...value.toMap(),
  };
}
