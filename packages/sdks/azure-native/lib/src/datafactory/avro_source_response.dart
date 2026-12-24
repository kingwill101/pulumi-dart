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

/// A copy activity Avro source.
class const AvroSourceResponse({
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
  pulumi.Output<AvroSourceResponseStoreSettingsUnion?>?
  get storeSettingsValue => switch (storeSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<AvroSourceResponseStoreSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : AvroSourceResponseStoreSettingsUnion.fromValue(value),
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
sealed class AvroSourceResponseStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AvroSourceResponseStoreSettingsUnion item => item,
    AmazonS3CompatibleReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
        item,
      ),
    AmazonS3ReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(item),
    AzureBlobFSReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
        item,
      ),
    AzureBlobStorageReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
        item,
      ),
    AzureDataLakeStoreReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
        item,
      ),
    AzureFileStorageReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
        item,
      ),
    FileServerReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
        item,
      ),
    FtpReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(item),
    GoogleCloudStorageReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
        item,
      ),
    HdfsReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(item),
    HttpReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(item),
    LakeHouseReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(item),
    OracleCloudStorageReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
        item,
      ),
    SftpReadSettingsResponse item =>
      AvroSourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(item),
    Map map => pulumi.decodeObject(
      map,
      AvroSourceResponseStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AvroSourceResponseStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
        AmazonS3CompatibleReadSettingsResponse.fromMap(map),
      ),
    'AmazonS3ReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
        AmazonS3ReadSettingsResponse.fromMap(map),
      ),
    'AzureBlobFSReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
        AzureBlobFSReadSettingsResponse.fromMap(map),
      ),
    'AzureBlobStorageReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
        AzureBlobStorageReadSettingsResponse.fromMap(map),
      ),
    'AzureDataLakeStoreReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
        AzureDataLakeStoreReadSettingsResponse.fromMap(map),
      ),
    'AzureFileStorageReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
        AzureFileStorageReadSettingsResponse.fromMap(map),
      ),
    'FileServerReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
        FileServerReadSettingsResponse.fromMap(map),
      ),
    'FtpReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(
        FtpReadSettingsResponse.fromMap(map),
      ),
    'GoogleCloudStorageReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
        GoogleCloudStorageReadSettingsResponse.fromMap(map),
      ),
    'HdfsReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(
        HdfsReadSettingsResponse.fromMap(map),
      ),
    'HttpReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(
        HttpReadSettingsResponse.fromMap(map),
      ),
    'LakeHouseReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
        LakeHouseReadSettingsResponse.fromMap(map),
      ),
    'OracleCloudStorageReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
        OracleCloudStorageReadSettingsResponse.fromMap(map),
      ),
    'SftpReadSettings' =>
      AvroSourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(
        SftpReadSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AvroSourceResponseStoreSettingsUnion discriminator',
    ),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsAmazonS3CompatibleReadSettingsResponse(
  final AmazonS3CompatibleReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsAmazonS3ReadSettingsResponse(
  final AmazonS3ReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3ReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsAzureBlobFSReadSettingsResponse(
  final AzureBlobFSReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsAzureBlobStorageReadSettingsResponse(
  final AzureBlobStorageReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsAzureDataLakeStoreReadSettingsResponse(
  final AzureDataLakeStoreReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsAzureFileStorageReadSettingsResponse(
  final AzureFileStorageReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsFileServerReadSettingsResponse(
  final FileServerReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsFtpReadSettingsResponse(
  final FtpReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpReadSettings', ...value.toMap()};
}

final class const AvroSourceResponseStoreSettingsUnionAsGoogleCloudStorageReadSettingsResponse(
  final GoogleCloudStorageReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsHdfsReadSettingsResponse(
  final HdfsReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HdfsReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsHttpReadSettingsResponse(
  final HttpReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsLakeHouseReadSettingsResponse(
  final LakeHouseReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsOracleCloudStorageReadSettingsResponse(
  final OracleCloudStorageReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const AvroSourceResponseStoreSettingsUnionAsSftpReadSettingsResponse(
  final SftpReadSettingsResponse value,
) extends AvroSourceResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpReadSettings',
    ...value.toMap(),
  };
}
