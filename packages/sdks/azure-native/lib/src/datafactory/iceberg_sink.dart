import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_fswrite_settings.dart';
import 'azure_blob_storage_write_settings.dart';
import 'azure_data_lake_store_write_settings.dart';
import 'azure_file_storage_write_settings.dart';
import 'file_server_write_settings.dart';
import 'iceberg_write_settings.dart';
import 'lake_house_write_settings.dart';
import 'sftp_write_settings.dart';

/// A copy activity Iceberg sink.
class const IcebergSink({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Iceberg format settings.
  final pulumi.Input<IcebergWriteSettings?>? formatSettings,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// Iceberg store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy sink type.
  /// Expected value is 'IcebergSink'.
  required final pulumi.Input<String> type,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<IcebergSinkStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input => pulumi.decodeUnionInput<IcebergSinkStoreSettingsUnion?>(
          input,
          (value) => value == null
              ? null
              : IcebergSinkStoreSettingsUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            IcebergWriteSettings,
            Map<String, dynamic>
          >(formatSettings, (value) => value.toMap()),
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
      formatSettings: pulumi.decodeOptionalObjectInput(
        map['formatSettings'],
        IcebergWriteSettings.fromMap,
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
sealed class IcebergSinkStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    IcebergSinkStoreSettingsUnion item => item,
    AzureBlobFSWriteSettings item =>
      IcebergSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(item),
    AzureBlobStorageWriteSettings item =>
      IcebergSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(item),
    AzureDataLakeStoreWriteSettings item =>
      IcebergSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(item),
    AzureFileStorageWriteSettings item =>
      IcebergSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(item),
    FileServerWriteSettings item =>
      IcebergSinkStoreSettingsUnionAsFileServerWriteSettings(item),
    LakeHouseWriteSettings item =>
      IcebergSinkStoreSettingsUnionAsLakeHouseWriteSettings(item),
    SftpWriteSettings item => IcebergSinkStoreSettingsUnionAsSftpWriteSettings(
      item,
    ),
    Map map => pulumi.decodeObject(map, IcebergSinkStoreSettingsUnion.fromMap),
    _ => throw FormatException('Invalid IcebergSinkStoreSettingsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureBlobFSWriteSettings' =>
      IcebergSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(
        AzureBlobFSWriteSettings.fromMap(map),
      ),
    'AzureBlobStorageWriteSettings' =>
      IcebergSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(
        AzureBlobStorageWriteSettings.fromMap(map),
      ),
    'AzureDataLakeStoreWriteSettings' =>
      IcebergSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(
        AzureDataLakeStoreWriteSettings.fromMap(map),
      ),
    'AzureFileStorageWriteSettings' =>
      IcebergSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(
        AzureFileStorageWriteSettings.fromMap(map),
      ),
    'FileServerWriteSettings' =>
      IcebergSinkStoreSettingsUnionAsFileServerWriteSettings(
        FileServerWriteSettings.fromMap(map),
      ),
    'LakeHouseWriteSettings' =>
      IcebergSinkStoreSettingsUnionAsLakeHouseWriteSettings(
        LakeHouseWriteSettings.fromMap(map),
      ),
    'SftpWriteSettings' => IcebergSinkStoreSettingsUnionAsSftpWriteSettings(
      SftpWriteSettings.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown IcebergSinkStoreSettingsUnion discriminator',
    ),
  };
}

final class const IcebergSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(
  final AzureBlobFSWriteSettings value,
) extends IcebergSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(
  final AzureBlobStorageWriteSettings value,
) extends IcebergSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(
  final AzureDataLakeStoreWriteSettings value,
) extends IcebergSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(
  final AzureFileStorageWriteSettings value,
) extends IcebergSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkStoreSettingsUnionAsFileServerWriteSettings(
  final FileServerWriteSettings value,
) extends IcebergSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkStoreSettingsUnionAsLakeHouseWriteSettings(
  final LakeHouseWriteSettings value,
) extends IcebergSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkStoreSettingsUnionAsSftpWriteSettings(
  final SftpWriteSettings value,
) extends IcebergSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpWriteSettings',
    ...value.toMap(),
  };
}
