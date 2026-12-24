import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_write_settings.dart';
import 'azure_blob_fswrite_settings.dart';
import 'azure_blob_storage_write_settings.dart';
import 'azure_data_lake_store_write_settings.dart';
import 'azure_file_storage_write_settings.dart';
import 'file_server_write_settings.dart';
import 'lake_house_write_settings.dart';
import 'sftp_write_settings.dart';

/// A copy activity Avro sink.
class const AvroSink({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Avro format settings.
  final pulumi.Input<AvroWriteSettings?>? formatSettings,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// Avro store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy sink type.
  /// Expected value is 'AvroSink'.
  required final pulumi.Input<String> type,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<AvroSinkStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input => pulumi.decodeUnionInput<AvroSinkStoreSettingsUnion?>(
          input,
          (value) => value == null
              ? null
              : AvroSinkStoreSettingsUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AvroWriteSettings,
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
        AvroWriteSettings.fromMap,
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
sealed class AvroSinkStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AvroSinkStoreSettingsUnion item => item,
    AzureBlobFSWriteSettings item =>
      AvroSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(item),
    AzureBlobStorageWriteSettings item =>
      AvroSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(item),
    AzureDataLakeStoreWriteSettings item =>
      AvroSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(item),
    AzureFileStorageWriteSettings item =>
      AvroSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(item),
    FileServerWriteSettings item =>
      AvroSinkStoreSettingsUnionAsFileServerWriteSettings(item),
    LakeHouseWriteSettings item =>
      AvroSinkStoreSettingsUnionAsLakeHouseWriteSettings(item),
    SftpWriteSettings item => AvroSinkStoreSettingsUnionAsSftpWriteSettings(
      item,
    ),
    Map map => pulumi.decodeObject(map, AvroSinkStoreSettingsUnion.fromMap),
    _ => throw FormatException('Invalid AvroSinkStoreSettingsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureBlobFSWriteSettings' =>
      AvroSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(
        AzureBlobFSWriteSettings.fromMap(map),
      ),
    'AzureBlobStorageWriteSettings' =>
      AvroSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(
        AzureBlobStorageWriteSettings.fromMap(map),
      ),
    'AzureDataLakeStoreWriteSettings' =>
      AvroSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(
        AzureDataLakeStoreWriteSettings.fromMap(map),
      ),
    'AzureFileStorageWriteSettings' =>
      AvroSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(
        AzureFileStorageWriteSettings.fromMap(map),
      ),
    'FileServerWriteSettings' =>
      AvroSinkStoreSettingsUnionAsFileServerWriteSettings(
        FileServerWriteSettings.fromMap(map),
      ),
    'LakeHouseWriteSettings' =>
      AvroSinkStoreSettingsUnionAsLakeHouseWriteSettings(
        LakeHouseWriteSettings.fromMap(map),
      ),
    'SftpWriteSettings' => AvroSinkStoreSettingsUnionAsSftpWriteSettings(
      SftpWriteSettings.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown AvroSinkStoreSettingsUnion discriminator',
    ),
  };
}

final class const AvroSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(
  final AzureBlobFSWriteSettings value,
) extends AvroSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(
  final AzureBlobStorageWriteSettings value,
) extends AvroSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(
  final AzureDataLakeStoreWriteSettings value,
) extends AvroSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(
  final AzureFileStorageWriteSettings value,
) extends AvroSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkStoreSettingsUnionAsFileServerWriteSettings(
  final FileServerWriteSettings value,
) extends AvroSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkStoreSettingsUnionAsLakeHouseWriteSettings(
  final LakeHouseWriteSettings value,
) extends AvroSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkStoreSettingsUnionAsSftpWriteSettings(
  final SftpWriteSettings value,
) extends AvroSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpWriteSettings',
    ...value.toMap(),
  };
}
