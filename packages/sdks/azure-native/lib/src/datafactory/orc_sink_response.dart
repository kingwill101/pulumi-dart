import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_fswrite_settings_response.dart';
import 'azure_blob_storage_write_settings_response.dart';
import 'azure_data_lake_store_write_settings_response.dart';
import 'azure_file_storage_write_settings_response.dart';
import 'file_server_write_settings_response.dart';
import 'lake_house_write_settings_response.dart';
import 'orc_write_settings_response.dart';
import 'sftp_write_settings_response.dart';

/// A copy activity ORC sink.
class const OrcSinkResponse({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// ORC format settings.
  final pulumi.Input<OrcWriteSettingsResponse?>? formatSettings,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// ORC store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy sink type.
  /// Expected value is 'OrcSink'.
  required final pulumi.Input<String> type,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<OrcSinkResponseStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<OrcSinkResponseStoreSettingsUnion?>(
            input,
            (value) => value == null
                ? null
                : OrcSinkResponseStoreSettingsUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            OrcWriteSettingsResponse,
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
        OrcWriteSettingsResponse.fromMap,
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
sealed class OrcSinkResponseStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    OrcSinkResponseStoreSettingsUnion item => item,
    AzureBlobFSWriteSettingsResponse item =>
      OrcSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(item),
    AzureBlobStorageWriteSettingsResponse item =>
      OrcSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
        item,
      ),
    AzureDataLakeStoreWriteSettingsResponse item =>
      OrcSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
        item,
      ),
    AzureFileStorageWriteSettingsResponse item =>
      OrcSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
        item,
      ),
    FileServerWriteSettingsResponse item =>
      OrcSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(item),
    LakeHouseWriteSettingsResponse item =>
      OrcSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(item),
    SftpWriteSettingsResponse item =>
      OrcSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(item),
    Map map => pulumi.decodeObject(
      map,
      OrcSinkResponseStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid OrcSinkResponseStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureBlobFSWriteSettings' =>
      OrcSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
        AzureBlobFSWriteSettingsResponse.fromMap(map),
      ),
    'AzureBlobStorageWriteSettings' =>
      OrcSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
        AzureBlobStorageWriteSettingsResponse.fromMap(map),
      ),
    'AzureDataLakeStoreWriteSettings' =>
      OrcSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
        AzureDataLakeStoreWriteSettingsResponse.fromMap(map),
      ),
    'AzureFileStorageWriteSettings' =>
      OrcSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
        AzureFileStorageWriteSettingsResponse.fromMap(map),
      ),
    'FileServerWriteSettings' =>
      OrcSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
        FileServerWriteSettingsResponse.fromMap(map),
      ),
    'LakeHouseWriteSettings' =>
      OrcSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
        LakeHouseWriteSettingsResponse.fromMap(map),
      ),
    'SftpWriteSettings' =>
      OrcSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(
        SftpWriteSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown OrcSinkResponseStoreSettingsUnion discriminator',
    ),
  };
}

final class const OrcSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
  final AzureBlobFSWriteSettingsResponse value,
) extends OrcSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSWriteSettings',
    ...value.toMap(),
  };
}

final class const OrcSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
  final AzureBlobStorageWriteSettingsResponse value,
) extends OrcSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const OrcSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
  final AzureDataLakeStoreWriteSettingsResponse value,
) extends OrcSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreWriteSettings',
    ...value.toMap(),
  };
}

final class const OrcSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
  final AzureFileStorageWriteSettingsResponse value,
) extends OrcSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const OrcSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
  final FileServerWriteSettingsResponse value,
) extends OrcSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerWriteSettings',
    ...value.toMap(),
  };
}

final class const OrcSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
  final LakeHouseWriteSettingsResponse value,
) extends OrcSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseWriteSettings',
    ...value.toMap(),
  };
}

final class const OrcSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(
  final SftpWriteSettingsResponse value,
) extends OrcSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpWriteSettings',
    ...value.toMap(),
  };
}
