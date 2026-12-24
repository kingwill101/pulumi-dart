import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_fswrite_settings.dart';
import 'azure_blob_storage_write_settings.dart';
import 'azure_data_lake_store_write_settings.dart';
import 'azure_file_storage_write_settings.dart';
import 'file_server_write_settings.dart';
import 'json_write_settings.dart';
import 'lake_house_write_settings.dart';
import 'sftp_write_settings.dart';

/// A copy activity Json sink.
class const JsonSink({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Json format settings.
  final pulumi.Input<JsonWriteSettings?>? formatSettings,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// Json store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy sink type.
  /// Expected value is 'JsonSink'.
  required final pulumi.Input<String> type,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<JsonSinkStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input => pulumi.decodeUnionInput<JsonSinkStoreSettingsUnion?>(
          input,
          (value) => value == null
              ? null
              : JsonSinkStoreSettingsUnion.fromValue(value),
        ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            JsonWriteSettings,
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
        JsonWriteSettings.fromMap,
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
sealed class JsonSinkStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JsonSinkStoreSettingsUnion item => item,
    AzureBlobFSWriteSettings item =>
      JsonSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(item),
    AzureBlobStorageWriteSettings item =>
      JsonSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(item),
    AzureDataLakeStoreWriteSettings item =>
      JsonSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(item),
    AzureFileStorageWriteSettings item =>
      JsonSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(item),
    FileServerWriteSettings item =>
      JsonSinkStoreSettingsUnionAsFileServerWriteSettings(item),
    LakeHouseWriteSettings item =>
      JsonSinkStoreSettingsUnionAsLakeHouseWriteSettings(item),
    SftpWriteSettings item => JsonSinkStoreSettingsUnionAsSftpWriteSettings(
      item,
    ),
    Map map => pulumi.decodeObject(map, JsonSinkStoreSettingsUnion.fromMap),
    _ => throw FormatException('Invalid JsonSinkStoreSettingsUnion value'),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureBlobFSWriteSettings' =>
      JsonSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(
        AzureBlobFSWriteSettings.fromMap(map),
      ),
    'AzureBlobStorageWriteSettings' =>
      JsonSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(
        AzureBlobStorageWriteSettings.fromMap(map),
      ),
    'AzureDataLakeStoreWriteSettings' =>
      JsonSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(
        AzureDataLakeStoreWriteSettings.fromMap(map),
      ),
    'AzureFileStorageWriteSettings' =>
      JsonSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(
        AzureFileStorageWriteSettings.fromMap(map),
      ),
    'FileServerWriteSettings' =>
      JsonSinkStoreSettingsUnionAsFileServerWriteSettings(
        FileServerWriteSettings.fromMap(map),
      ),
    'LakeHouseWriteSettings' =>
      JsonSinkStoreSettingsUnionAsLakeHouseWriteSettings(
        LakeHouseWriteSettings.fromMap(map),
      ),
    'SftpWriteSettings' => JsonSinkStoreSettingsUnionAsSftpWriteSettings(
      SftpWriteSettings.fromMap(map),
    ),
    _ => throw FormatException(
      'Unknown JsonSinkStoreSettingsUnion discriminator',
    ),
  };
}

final class const JsonSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(
  final AzureBlobFSWriteSettings value,
) extends JsonSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(
  final AzureBlobStorageWriteSettings value,
) extends JsonSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(
  final AzureDataLakeStoreWriteSettings value,
) extends JsonSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(
  final AzureFileStorageWriteSettings value,
) extends JsonSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkStoreSettingsUnionAsFileServerWriteSettings(
  final FileServerWriteSettings value,
) extends JsonSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkStoreSettingsUnionAsLakeHouseWriteSettings(
  final LakeHouseWriteSettings value,
) extends JsonSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkStoreSettingsUnionAsSftpWriteSettings(
  final SftpWriteSettings value,
) extends JsonSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpWriteSettings',
    ...value.toMap(),
  };
}
