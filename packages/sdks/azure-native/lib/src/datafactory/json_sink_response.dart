import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_fswrite_settings_response.dart';
import 'azure_blob_storage_write_settings_response.dart';
import 'azure_data_lake_store_write_settings_response.dart';
import 'azure_file_storage_write_settings_response.dart';
import 'file_server_write_settings_response.dart';
import 'json_write_settings_response.dart';
import 'lake_house_write_settings_response.dart';
import 'sftp_write_settings_response.dart';

/// A copy activity Json sink.
class const JsonSinkResponse({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Json format settings.
  final pulumi.Input<JsonWriteSettingsResponse?>? formatSettings,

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
  pulumi.Output<JsonSinkResponseStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<JsonSinkResponseStoreSettingsUnion?>(
            input,
            (value) => value == null
                ? null
                : JsonSinkResponseStoreSettingsUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            JsonWriteSettingsResponse,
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
        JsonWriteSettingsResponse.fromMap,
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
sealed class JsonSinkResponseStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JsonSinkResponseStoreSettingsUnion item => item,
    AzureBlobFSWriteSettingsResponse item =>
      JsonSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
        item,
      ),
    AzureBlobStorageWriteSettingsResponse item =>
      JsonSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
        item,
      ),
    AzureDataLakeStoreWriteSettingsResponse item =>
      JsonSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
        item,
      ),
    AzureFileStorageWriteSettingsResponse item =>
      JsonSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
        item,
      ),
    FileServerWriteSettingsResponse item =>
      JsonSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(item),
    LakeHouseWriteSettingsResponse item =>
      JsonSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(item),
    SftpWriteSettingsResponse item =>
      JsonSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(item),
    Map map => pulumi.decodeObject(
      map,
      JsonSinkResponseStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid JsonSinkResponseStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureBlobFSWriteSettings' =>
      JsonSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
        AzureBlobFSWriteSettingsResponse.fromMap(map),
      ),
    'AzureBlobStorageWriteSettings' =>
      JsonSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
        AzureBlobStorageWriteSettingsResponse.fromMap(map),
      ),
    'AzureDataLakeStoreWriteSettings' =>
      JsonSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
        AzureDataLakeStoreWriteSettingsResponse.fromMap(map),
      ),
    'AzureFileStorageWriteSettings' =>
      JsonSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
        AzureFileStorageWriteSettingsResponse.fromMap(map),
      ),
    'FileServerWriteSettings' =>
      JsonSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
        FileServerWriteSettingsResponse.fromMap(map),
      ),
    'LakeHouseWriteSettings' =>
      JsonSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
        LakeHouseWriteSettingsResponse.fromMap(map),
      ),
    'SftpWriteSettings' =>
      JsonSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(
        SftpWriteSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown JsonSinkResponseStoreSettingsUnion discriminator',
    ),
  };
}

final class const JsonSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
  final AzureBlobFSWriteSettingsResponse value,
) extends JsonSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
  final AzureBlobStorageWriteSettingsResponse value,
) extends JsonSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
  final AzureDataLakeStoreWriteSettingsResponse value,
) extends JsonSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
  final AzureFileStorageWriteSettingsResponse value,
) extends JsonSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
  final FileServerWriteSettingsResponse value,
) extends JsonSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
  final LakeHouseWriteSettingsResponse value,
) extends JsonSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseWriteSettings',
    ...value.toMap(),
  };
}

final class const JsonSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(
  final SftpWriteSettingsResponse value,
) extends JsonSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpWriteSettings',
    ...value.toMap(),
  };
}
