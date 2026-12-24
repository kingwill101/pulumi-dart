import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_fswrite_settings.dart';
import 'azure_blob_storage_write_settings.dart';
import 'azure_data_lake_store_write_settings.dart';
import 'azure_file_storage_write_settings.dart';
import 'file_server_write_settings.dart';
import 'lake_house_write_settings.dart';
import 'sftp_write_settings.dart';

/// A copy activity Binary sink.
class const BinarySink({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// Binary store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy sink type.
  /// Expected value is 'BinarySink'.
  required final pulumi.Input<String> type,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<BinarySinkStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input => pulumi.decodeUnionInput<BinarySinkStoreSettingsUnion?>(
          input,
          (value) => value == null
              ? null
              : BinarySinkStoreSettingsUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'maxConcurrentConnections': ?maxConcurrentConnections,
      'sinkRetryCount': ?sinkRetryCount,
      'sinkRetryWait': ?sinkRetryWait,
      'storeSettings': ?storeSettings,
      'type': type,
      'writeBatchSize': ?writeBatchSize,
      'writeBatchTimeout': ?writeBatchTimeout,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      disableMetricsCollection: pulumi.decodeOptionalInput(
        map['disableMetricsCollection'],
        (value) => value,
      ),
      maxConcurrentConnections: pulumi.decodeOptionalInput(
        map['maxConcurrentConnections'],
        (value) => value,
      ),
      sinkRetryCount: pulumi.decodeOptionalInput(
        map['sinkRetryCount'],
        (value) => value,
      ),
      sinkRetryWait: pulumi.decodeOptionalInput(
        map['sinkRetryWait'],
        (value) => value,
      ),
      storeSettings: pulumi.decodeOptionalInput(
        map['storeSettings'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      writeBatchSize: pulumi.decodeOptionalInput(
        map['writeBatchSize'],
        (value) => value,
      ),
      writeBatchTimeout: pulumi.decodeOptionalInput(
        map['writeBatchTimeout'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class BinarySinkStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BinarySinkStoreSettingsUnion item => item,
    AzureBlobFSWriteSettings item =>
      BinarySinkStoreSettingsUnionAsAzureBlobFSWriteSettings(item),
    AzureBlobStorageWriteSettings item =>
      BinarySinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(item),
    AzureDataLakeStoreWriteSettings item =>
      BinarySinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(item),
    AzureFileStorageWriteSettings item =>
      BinarySinkStoreSettingsUnionAsAzureFileStorageWriteSettings(item),
    FileServerWriteSettings item =>
      BinarySinkStoreSettingsUnionAsFileServerWriteSettings(item),
    LakeHouseWriteSettings item =>
      BinarySinkStoreSettingsUnionAsLakeHouseWriteSettings(item),
    SftpWriteSettings item => BinarySinkStoreSettingsUnionAsSftpWriteSettings(
      item,
    ),
    Map map => pulumi.decodeObject(map, BinarySinkStoreSettingsUnion.fromMap),
    _ => throw FormatException('Invalid BinarySinkStoreSettingsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureBlobFSWriteSettings' =>
      BinarySinkStoreSettingsUnionAsAzureBlobFSWriteSettings(
        AzureBlobFSWriteSettings.fromMap(map),
      ),
    'AzureBlobStorageWriteSettings' =>
      BinarySinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(
        AzureBlobStorageWriteSettings.fromMap(map),
      ),
    'AzureDataLakeStoreWriteSettings' =>
      BinarySinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(
        AzureDataLakeStoreWriteSettings.fromMap(map),
      ),
    'AzureFileStorageWriteSettings' =>
      BinarySinkStoreSettingsUnionAsAzureFileStorageWriteSettings(
        AzureFileStorageWriteSettings.fromMap(map),
      ),
    'FileServerWriteSettings' =>
      BinarySinkStoreSettingsUnionAsFileServerWriteSettings(
        FileServerWriteSettings.fromMap(map),
      ),
    'LakeHouseWriteSettings' =>
      BinarySinkStoreSettingsUnionAsLakeHouseWriteSettings(
        LakeHouseWriteSettings.fromMap(map),
      ),
    'SftpWriteSettings' => BinarySinkStoreSettingsUnionAsSftpWriteSettings(
      SftpWriteSettings.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown BinarySinkStoreSettingsUnion discriminator',
    ),
  };
}

final class const BinarySinkStoreSettingsUnionAsAzureBlobFSWriteSettings(
  final AzureBlobFSWriteSettings value,
) extends BinarySinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSWriteSettings',
    ...value.toMap(),
  };
}

final class const BinarySinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(
  final AzureBlobStorageWriteSettings value,
) extends BinarySinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const BinarySinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(
  final AzureDataLakeStoreWriteSettings value,
) extends BinarySinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreWriteSettings',
    ...value.toMap(),
  };
}

final class const BinarySinkStoreSettingsUnionAsAzureFileStorageWriteSettings(
  final AzureFileStorageWriteSettings value,
) extends BinarySinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const BinarySinkStoreSettingsUnionAsFileServerWriteSettings(
  final FileServerWriteSettings value,
) extends BinarySinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerWriteSettings',
    ...value.toMap(),
  };
}

final class const BinarySinkStoreSettingsUnionAsLakeHouseWriteSettings(
  final LakeHouseWriteSettings value,
) extends BinarySinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseWriteSettings',
    ...value.toMap(),
  };
}

final class const BinarySinkStoreSettingsUnionAsSftpWriteSettings(
  final SftpWriteSettings value,
) extends BinarySinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpWriteSettings',
    ...value.toMap(),
  };
}
