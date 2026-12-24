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
import 'json_read_settings_response.dart';
import 'lake_house_read_settings_response.dart';
import 'oracle_cloud_storage_read_settings_response.dart';
import 'sftp_read_settings_response.dart';

/// A copy activity Json source.
class const JsonSourceResponse({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Json format settings.
  final pulumi.Input<JsonReadSettingsResponse?>? formatSettings,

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
  pulumi.Output<JsonSourceResponseStoreSettingsUnion?>?
  get storeSettingsValue => switch (storeSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<JsonSourceResponseStoreSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : JsonSourceResponseStoreSettingsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            JsonReadSettingsResponse,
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
        JsonReadSettingsResponse.fromMap,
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
sealed class JsonSourceResponseStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JsonSourceResponseStoreSettingsUnion item => item,
    AmazonS3CompatibleReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
        item,
      ),
    AmazonS3ReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(item),
    AzureBlobFSReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
        item,
      ),
    AzureBlobStorageReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
        item,
      ),
    AzureDataLakeStoreReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
        item,
      ),
    AzureFileStorageReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
        item,
      ),
    FileServerReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
        item,
      ),
    FtpReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(item),
    GoogleCloudStorageReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
        item,
      ),
    HdfsReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(item),
    HttpReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(item),
    LakeHouseReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(item),
    OracleCloudStorageReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
        item,
      ),
    SftpReadSettingsResponse item =>
      JsonSourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(item),
    Map map => pulumi.decodeObject(
      map,
      JsonSourceResponseStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid JsonSourceResponseStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
        AmazonS3CompatibleReadSettingsResponse.fromMap(map),
      ),
    'AmazonS3ReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
        AmazonS3ReadSettingsResponse.fromMap(map),
      ),
    'AzureBlobFSReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
        AzureBlobFSReadSettingsResponse.fromMap(map),
      ),
    'AzureBlobStorageReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
        AzureBlobStorageReadSettingsResponse.fromMap(map),
      ),
    'AzureDataLakeStoreReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
        AzureDataLakeStoreReadSettingsResponse.fromMap(map),
      ),
    'AzureFileStorageReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
        AzureFileStorageReadSettingsResponse.fromMap(map),
      ),
    'FileServerReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
        FileServerReadSettingsResponse.fromMap(map),
      ),
    'FtpReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(
        FtpReadSettingsResponse.fromMap(map),
      ),
    'GoogleCloudStorageReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
        GoogleCloudStorageReadSettingsResponse.fromMap(map),
      ),
    'HdfsReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(
        HdfsReadSettingsResponse.fromMap(map),
      ),
    'HttpReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(
        HttpReadSettingsResponse.fromMap(map),
      ),
    'LakeHouseReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
        LakeHouseReadSettingsResponse.fromMap(map),
      ),
    'OracleCloudStorageReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
        OracleCloudStorageReadSettingsResponse.fromMap(map),
      ),
    'SftpReadSettings' =>
      JsonSourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(
        SftpReadSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown JsonSourceResponseStoreSettingsUnion discriminator',
    ),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
  final AmazonS3CompatibleReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
  final AmazonS3ReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3ReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
  final AzureBlobFSReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
  final AzureBlobStorageReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
  final AzureDataLakeStoreReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
  final AzureFileStorageReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
  final FileServerReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(
  final FtpReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpReadSettings', ...value.toMap()};
}

final class const JsonSourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
  final GoogleCloudStorageReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(
  final HdfsReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HdfsReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(
  final HttpReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
  final LakeHouseReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
  final OracleCloudStorageReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const JsonSourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(
  final SftpReadSettingsResponse value,
) extends JsonSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpReadSettings',
    ...value.toMap(),
  };
}
