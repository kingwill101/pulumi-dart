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
import 'xml_read_settings.dart';

/// A copy activity Xml source.
class const XmlSource({
  /// Specifies the additional columns to be added to source data. Type: array of objects(AdditionalColumns) (or Expression with resultType array of objects).
  final pulumi.Input<dynamic>? additionalColumns,

  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Xml format settings.
  final pulumi.Input<XmlReadSettings?>? formatSettings,

  /// The maximum concurrent connection count for the source data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Source retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sourceRetryCount,

  /// Source retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sourceRetryWait,

  /// Xml store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy source type.
  /// Expected value is 'XmlSource'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<XmlSourceStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input => pulumi.decodeUnionInput<XmlSourceStoreSettingsUnion?>(
          input,
          (value) => value == null
              ? null
              : XmlSourceStoreSettingsUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'additionalColumns': ?additionalColumns,
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            XmlReadSettings,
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
        XmlReadSettings.fromMap,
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
sealed class XmlSourceStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    XmlSourceStoreSettingsUnion item => item,
    AmazonS3CompatibleReadSettings item =>
      XmlSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(item),
    AmazonS3ReadSettings item =>
      XmlSourceStoreSettingsUnionAsAmazonS3ReadSettings(item),
    AzureBlobFSReadSettings item =>
      XmlSourceStoreSettingsUnionAsAzureBlobFSReadSettings(item),
    AzureBlobStorageReadSettings item =>
      XmlSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(item),
    AzureDataLakeStoreReadSettings item =>
      XmlSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(item),
    AzureFileStorageReadSettings item =>
      XmlSourceStoreSettingsUnionAsAzureFileStorageReadSettings(item),
    FileServerReadSettings item =>
      XmlSourceStoreSettingsUnionAsFileServerReadSettings(item),
    FtpReadSettings item => XmlSourceStoreSettingsUnionAsFtpReadSettings(item),
    GoogleCloudStorageReadSettings item =>
      XmlSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(item),
    HdfsReadSettings item => XmlSourceStoreSettingsUnionAsHdfsReadSettings(
      item,
    ),
    HttpReadSettings item => XmlSourceStoreSettingsUnionAsHttpReadSettings(
      item,
    ),
    LakeHouseReadSettings item =>
      XmlSourceStoreSettingsUnionAsLakeHouseReadSettings(item),
    OracleCloudStorageReadSettings item =>
      XmlSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(item),
    SftpReadSettings item => XmlSourceStoreSettingsUnionAsSftpReadSettings(
      item,
    ),
    Map map => pulumi.decodeObject(map, XmlSourceStoreSettingsUnion.fromMap),
    _ => throw FormatException('Invalid XmlSourceStoreSettingsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AmazonS3CompatibleReadSettings' =>
      XmlSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
        AmazonS3CompatibleReadSettings.fromMap(map),
      ),
    'AmazonS3ReadSettings' => XmlSourceStoreSettingsUnionAsAmazonS3ReadSettings(
      AmazonS3ReadSettings.fromMap(map),
    ),
    'AzureBlobFSReadSettings' =>
      XmlSourceStoreSettingsUnionAsAzureBlobFSReadSettings(
        AzureBlobFSReadSettings.fromMap(map),
      ),
    'AzureBlobStorageReadSettings' =>
      XmlSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(
        AzureBlobStorageReadSettings.fromMap(map),
      ),
    'AzureDataLakeStoreReadSettings' =>
      XmlSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
        AzureDataLakeStoreReadSettings.fromMap(map),
      ),
    'AzureFileStorageReadSettings' =>
      XmlSourceStoreSettingsUnionAsAzureFileStorageReadSettings(
        AzureFileStorageReadSettings.fromMap(map),
      ),
    'FileServerReadSettings' =>
      XmlSourceStoreSettingsUnionAsFileServerReadSettings(
        FileServerReadSettings.fromMap(map),
      ),
    'FtpReadSettings' => XmlSourceStoreSettingsUnionAsFtpReadSettings(
      FtpReadSettings.fromMap(map),
    ),
    'GoogleCloudStorageReadSettings' =>
      XmlSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(
        GoogleCloudStorageReadSettings.fromMap(map),
      ),
    'HdfsReadSettings' => XmlSourceStoreSettingsUnionAsHdfsReadSettings(
      HdfsReadSettings.fromMap(map),
    ),
    'HttpReadSettings' => XmlSourceStoreSettingsUnionAsHttpReadSettings(
      HttpReadSettings.fromMap(map),
    ),
    'LakeHouseReadSettings' =>
      XmlSourceStoreSettingsUnionAsLakeHouseReadSettings(
        LakeHouseReadSettings.fromMap(map),
      ),
    'OracleCloudStorageReadSettings' =>
      XmlSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(
        OracleCloudStorageReadSettings.fromMap(map),
      ),
    'SftpReadSettings' => XmlSourceStoreSettingsUnionAsSftpReadSettings(
      SftpReadSettings.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown XmlSourceStoreSettingsUnion discriminator',
    ),
  };
}

final class const XmlSourceStoreSettingsUnionAsAmazonS3CompatibleReadSettings(
  final AmazonS3CompatibleReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3CompatibleReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsAmazonS3ReadSettings(
  final AmazonS3ReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AmazonS3ReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsAzureBlobFSReadSettings(
  final AzureBlobFSReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsAzureBlobStorageReadSettings(
  final AzureBlobStorageReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsAzureDataLakeStoreReadSettings(
  final AzureDataLakeStoreReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsAzureFileStorageReadSettings(
  final AzureFileStorageReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsFileServerReadSettings(
  final FileServerReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsFtpReadSettings(
  final FtpReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'FtpReadSettings', ...value.toMap()};
}

final class const XmlSourceStoreSettingsUnionAsGoogleCloudStorageReadSettings(
  final GoogleCloudStorageReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'GoogleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsHdfsReadSettings(
  final HdfsReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HdfsReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsHttpReadSettings(
  final HttpReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'HttpReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsLakeHouseReadSettings(
  final LakeHouseReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsOracleCloudStorageReadSettings(
  final OracleCloudStorageReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'OracleCloudStorageReadSettings',
    ...value.toMap(),
  };
}

final class const XmlSourceStoreSettingsUnionAsSftpReadSettings(
  final SftpReadSettings value,
) extends XmlSourceStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpReadSettings',
    ...value.toMap(),
  };
}
