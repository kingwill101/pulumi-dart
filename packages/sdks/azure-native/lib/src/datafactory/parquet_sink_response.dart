import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_fswrite_settings_response.dart';
import 'azure_blob_storage_write_settings_response.dart';
import 'azure_data_lake_store_write_settings_response.dart';
import 'azure_file_storage_write_settings_response.dart';
import 'file_server_write_settings_response.dart';
import 'lake_house_write_settings_response.dart';
import 'parquet_write_settings_response.dart';
import 'sftp_write_settings_response.dart';

/// A copy activity Parquet sink.
class const ParquetSinkResponse({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Parquet format settings.
  final pulumi.Input<ParquetWriteSettingsResponse?>? formatSettings,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// Parquet store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy sink type.
  /// Expected value is 'ParquetSink'.
  required final pulumi.Input<String> type,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<ParquetSinkResponseStoreSettingsUnion?>?
  get storeSettingsValue => switch (storeSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ParquetSinkResponseStoreSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : ParquetSinkResponseStoreSettingsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ParquetWriteSettingsResponse,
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
        ParquetWriteSettingsResponse.fromMap,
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
sealed class ParquetSinkResponseStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ParquetSinkResponseStoreSettingsUnion item => item,
    AzureBlobFSWriteSettingsResponse item =>
      ParquetSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
        item,
      ),
    AzureBlobStorageWriteSettingsResponse item =>
      ParquetSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
        item,
      ),
    AzureDataLakeStoreWriteSettingsResponse item =>
      ParquetSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
        item,
      ),
    AzureFileStorageWriteSettingsResponse item =>
      ParquetSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
        item,
      ),
    FileServerWriteSettingsResponse item =>
      ParquetSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
        item,
      ),
    LakeHouseWriteSettingsResponse item =>
      ParquetSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
        item,
      ),
    SftpWriteSettingsResponse item =>
      ParquetSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(item),
    Map map => pulumi.decodeObject(
      map,
      ParquetSinkResponseStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ParquetSinkResponseStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureBlobFSWriteSettings' =>
      ParquetSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
        AzureBlobFSWriteSettingsResponse.fromMap(map),
      ),
    'AzureBlobStorageWriteSettings' =>
      ParquetSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
        AzureBlobStorageWriteSettingsResponse.fromMap(map),
      ),
    'AzureDataLakeStoreWriteSettings' =>
      ParquetSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
        AzureDataLakeStoreWriteSettingsResponse.fromMap(map),
      ),
    'AzureFileStorageWriteSettings' =>
      ParquetSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
        AzureFileStorageWriteSettingsResponse.fromMap(map),
      ),
    'FileServerWriteSettings' =>
      ParquetSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
        FileServerWriteSettingsResponse.fromMap(map),
      ),
    'LakeHouseWriteSettings' =>
      ParquetSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
        LakeHouseWriteSettingsResponse.fromMap(map),
      ),
    'SftpWriteSettings' =>
      ParquetSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(
        SftpWriteSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ParquetSinkResponseStoreSettingsUnion discriminator',
    ),
  };
}

final class const ParquetSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
  final AzureBlobFSWriteSettingsResponse value,
) extends ParquetSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSWriteSettings',
    ...value.toMap(),
  };
}

final class const ParquetSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
  final AzureBlobStorageWriteSettingsResponse value,
) extends ParquetSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const ParquetSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
  final AzureDataLakeStoreWriteSettingsResponse value,
) extends ParquetSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreWriteSettings',
    ...value.toMap(),
  };
}

final class const ParquetSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
  final AzureFileStorageWriteSettingsResponse value,
) extends ParquetSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const ParquetSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
  final FileServerWriteSettingsResponse value,
) extends ParquetSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerWriteSettings',
    ...value.toMap(),
  };
}

final class const ParquetSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
  final LakeHouseWriteSettingsResponse value,
) extends ParquetSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseWriteSettings',
    ...value.toMap(),
  };
}

final class const ParquetSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(
  final SftpWriteSettingsResponse value,
) extends ParquetSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpWriteSettings',
    ...value.toMap(),
  };
}
