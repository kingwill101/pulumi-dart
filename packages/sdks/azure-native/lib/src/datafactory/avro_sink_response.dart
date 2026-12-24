import 'package:pulumi/pulumi.dart' as pulumi;

import 'avro_write_settings_response.dart';
import 'azure_blob_fswrite_settings_response.dart';
import 'azure_blob_storage_write_settings_response.dart';
import 'azure_data_lake_store_write_settings_response.dart';
import 'azure_file_storage_write_settings_response.dart';
import 'file_server_write_settings_response.dart';
import 'lake_house_write_settings_response.dart';
import 'sftp_write_settings_response.dart';

/// A copy activity Avro sink.
class const AvroSinkResponse({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Avro format settings.
  final pulumi.Input<AvroWriteSettingsResponse?>? formatSettings,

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
  pulumi.Output<AvroSinkResponseStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<AvroSinkResponseStoreSettingsUnion?>(
            input,
            (value) => value == null
                ? null
                : AvroSinkResponseStoreSettingsUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            AvroWriteSettingsResponse,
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
        AvroWriteSettingsResponse.fromMap,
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
sealed class AvroSinkResponseStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    AvroSinkResponseStoreSettingsUnion item => item,
    AzureBlobFSWriteSettingsResponse item =>
      AvroSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
        item,
      ),
    AzureBlobStorageWriteSettingsResponse item =>
      AvroSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
        item,
      ),
    AzureDataLakeStoreWriteSettingsResponse item =>
      AvroSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
        item,
      ),
    AzureFileStorageWriteSettingsResponse item =>
      AvroSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
        item,
      ),
    FileServerWriteSettingsResponse item =>
      AvroSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(item),
    LakeHouseWriteSettingsResponse item =>
      AvroSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(item),
    SftpWriteSettingsResponse item =>
      AvroSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(item),
    Map map => pulumi.decodeObject(
      map,
      AvroSinkResponseStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid AvroSinkResponseStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureBlobFSWriteSettings' =>
      AvroSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
        AzureBlobFSWriteSettingsResponse.fromMap(map),
      ),
    'AzureBlobStorageWriteSettings' =>
      AvroSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
        AzureBlobStorageWriteSettingsResponse.fromMap(map),
      ),
    'AzureDataLakeStoreWriteSettings' =>
      AvroSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
        AzureDataLakeStoreWriteSettingsResponse.fromMap(map),
      ),
    'AzureFileStorageWriteSettings' =>
      AvroSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
        AzureFileStorageWriteSettingsResponse.fromMap(map),
      ),
    'FileServerWriteSettings' =>
      AvroSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
        FileServerWriteSettingsResponse.fromMap(map),
      ),
    'LakeHouseWriteSettings' =>
      AvroSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
        LakeHouseWriteSettingsResponse.fromMap(map),
      ),
    'SftpWriteSettings' =>
      AvroSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(
        SftpWriteSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown AvroSinkResponseStoreSettingsUnion discriminator',
    ),
  };
}

final class const AvroSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
  final AzureBlobFSWriteSettingsResponse value,
) extends AvroSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
  final AzureBlobStorageWriteSettingsResponse value,
) extends AvroSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
  final AzureDataLakeStoreWriteSettingsResponse value,
) extends AvroSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
  final AzureFileStorageWriteSettingsResponse value,
) extends AvroSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
  final FileServerWriteSettingsResponse value,
) extends AvroSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
  final LakeHouseWriteSettingsResponse value,
) extends AvroSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseWriteSettings',
    ...value.toMap(),
  };
}

final class const AvroSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(
  final SftpWriteSettingsResponse value,
) extends AvroSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpWriteSettings',
    ...value.toMap(),
  };
}
