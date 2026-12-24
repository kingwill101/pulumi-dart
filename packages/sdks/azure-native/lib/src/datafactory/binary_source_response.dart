import 'package:pulumi/pulumi.dart' as pulumi;

import 'amazon_s3_compatible_read_settings_response.dart';
import 'amazon_s3_read_settings_response.dart';
import 'azure_blob_fsread_settings_response.dart';
import 'azure_blob_storage_read_settings_response.dart';
import 'azure_data_lake_store_read_settings_response.dart';
import 'azure_file_storage_read_settings_response.dart';
import 'binary_read_settings_response.dart';
import 'file_server_read_settings_response.dart';
import 'ftp_read_settings_response.dart';
import 'google_cloud_storage_read_settings_response.dart';
import 'hdfs_read_settings_response.dart';
import 'http_read_settings_response.dart';
import 'lake_house_read_settings_response.dart';
import 'oracle_cloud_storage_read_settings_response.dart';
import 'sftp_read_settings_response.dart';

/// A copy activity Binary source.
class const BinarySourceResponse({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Binary format settings.
  final pulumi.Input<BinaryReadSettingsResponse?>? formatSettings,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Binary store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy source type.
  /// Expected value is 'BinarySource'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<BinarySourceResponseStoreSettingsUnion?>?
  get storeSettingsValue => switch (storeSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<BinarySourceResponseStoreSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : BinarySourceResponseStoreSettingsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            BinaryReadSettingsResponse,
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
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      formatSettings: pulumi.decodeOptionalObjectInput(
        map['formatSettings'],
        BinaryReadSettingsResponse.fromMap,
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
sealed class BinarySourceResponseStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BinarySourceResponseStoreSettingsUnion item => item,
    AmazonS3CompatibleReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
        item,
      ),
    AmazonS3ReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
        item,
      ),
    AzureBlobFSReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
        item,
      ),
    AzureBlobStorageReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
        item,
      ),
    AzureDataLakeStoreReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
        item,
      ),
    AzureFileStorageReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
        item,
      ),
    FileServerReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
        item,
      ),
    FtpReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(item),
    GoogleCloudStorageReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
        item,
      ),
    HdfsReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(item),
    HttpReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(item),
    LakeHouseReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
        item,
      ),
    OracleCloudStorageReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
        item,
      ),
    SftpReadSettingsResponse item =>
      BinarySourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(item),
    Map map => pulumi.decodeObject(
      map,
      BinarySourceResponseStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid BinarySourceResponseStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
        AmazonS3CompatibleReadSettingsResponse.fromMap(map),
      ),
    'AmazonS3ReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
        AmazonS3ReadSettingsResponse.fromMap(map),
      ),
    'AzureBlobFSReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
        AzureBlobFSReadSettingsResponse.fromMap(map),
      ),
    'AzureBlobStorageReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
        AzureBlobStorageReadSettingsResponse.fromMap(map),
      ),
    'AzureDataLakeStoreReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
        AzureDataLakeStoreReadSettingsResponse.fromMap(map),
      ),
    'AzureFileStorageReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
        AzureFileStorageReadSettingsResponse.fromMap(map),
      ),
    'FileServerReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
        FileServerReadSettingsResponse.fromMap(map),
      ),
    'FtpReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(
        FtpReadSettingsResponse.fromMap(map),
      ),
    'GoogleCloudStorageReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
        GoogleCloudStorageReadSettingsResponse.fromMap(map),
      ),
    'HdfsReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(
        HdfsReadSettingsResponse.fromMap(map),
      ),
    'HttpReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(
        HttpReadSettingsResponse.fromMap(map),
      ),
    'LakeHouseReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
        LakeHouseReadSettingsResponse.fromMap(map),
      ),
    'OracleCloudStorageReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
        OracleCloudStorageReadSettingsResponse.fromMap(map),
      ),
    'SftpReadSettings' =>
      BinarySourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(
        SftpReadSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown BinarySourceResponseStoreSettingsUnion discriminator',
    ),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
  final AmazonS3CompatibleReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
  final AmazonS3ReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3ReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
  final AzureBlobFSReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
  final AzureBlobStorageReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
  final AzureDataLakeStoreReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
  final AzureFileStorageReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
  final FileServerReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(
  final FtpReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpReadSettings', ...value.toMap()};
}

final class const BinarySourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
  final GoogleCloudStorageReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(
  final HdfsReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HdfsReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(
  final HttpReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
  final LakeHouseReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
  final OracleCloudStorageReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const BinarySourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(
  final SftpReadSettingsResponse value,
) extends BinarySourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpReadSettings',
    ...value.toMap(),
  };
}
