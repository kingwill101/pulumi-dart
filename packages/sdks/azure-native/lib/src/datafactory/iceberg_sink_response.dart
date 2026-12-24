import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_fswrite_settings_response.dart';
import 'azure_blob_storage_write_settings_response.dart';
import 'azure_data_lake_store_write_settings_response.dart';
import 'azure_file_storage_write_settings_response.dart';
import 'file_server_write_settings_response.dart';
import 'iceberg_write_settings_response.dart';
import 'lake_house_write_settings_response.dart';
import 'sftp_write_settings_response.dart';

/// A copy activity Iceberg sink.
class const IcebergSinkResponse({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// Iceberg format settings.
  final pulumi.Input<IcebergWriteSettingsResponse?>? formatSettings,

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
  pulumi.Output<IcebergSinkResponseStoreSettingsUnion?>?
  get storeSettingsValue => switch (storeSettings) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<IcebergSinkResponseStoreSettingsUnion?>(
        input,
        (value) => value == null
            ? null
            : IcebergSinkResponseStoreSettingsUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            IcebergWriteSettingsResponse,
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
        IcebergWriteSettingsResponse.fromMap,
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
sealed class IcebergSinkResponseStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    IcebergSinkResponseStoreSettingsUnion item => item,
    AzureBlobFSWriteSettingsResponse item =>
      IcebergSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
        item,
      ),
    AzureBlobStorageWriteSettingsResponse item =>
      IcebergSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
        item,
      ),
    AzureDataLakeStoreWriteSettingsResponse item =>
      IcebergSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
        item,
      ),
    AzureFileStorageWriteSettingsResponse item =>
      IcebergSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
        item,
      ),
    FileServerWriteSettingsResponse item =>
      IcebergSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
        item,
      ),
    LakeHouseWriteSettingsResponse item =>
      IcebergSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
        item,
      ),
    SftpWriteSettingsResponse item =>
      IcebergSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(item),
    Map map => pulumi.decodeObject(
      map,
      IcebergSinkResponseStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid IcebergSinkResponseStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureBlobFSWriteSettings' =>
      IcebergSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
        AzureBlobFSWriteSettingsResponse.fromMap(map),
      ),
    'AzureBlobStorageWriteSettings' =>
      IcebergSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
        AzureBlobStorageWriteSettingsResponse.fromMap(map),
      ),
    'AzureDataLakeStoreWriteSettings' =>
      IcebergSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
        AzureDataLakeStoreWriteSettingsResponse.fromMap(map),
      ),
    'AzureFileStorageWriteSettings' =>
      IcebergSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
        AzureFileStorageWriteSettingsResponse.fromMap(map),
      ),
    'FileServerWriteSettings' =>
      IcebergSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
        FileServerWriteSettingsResponse.fromMap(map),
      ),
    'LakeHouseWriteSettings' =>
      IcebergSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
        LakeHouseWriteSettingsResponse.fromMap(map),
      ),
    'SftpWriteSettings' =>
      IcebergSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(
        SftpWriteSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown IcebergSinkResponseStoreSettingsUnion discriminator',
    ),
  };
}

final class const IcebergSinkResponseStoreSettingsUnionAsAzureBlobFSWriteSettingsResponse(
  final AzureBlobFSWriteSettingsResponse value,
) extends IcebergSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkResponseStoreSettingsUnionAsAzureBlobStorageWriteSettingsResponse(
  final AzureBlobStorageWriteSettingsResponse value,
) extends IcebergSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkResponseStoreSettingsUnionAsAzureDataLakeStoreWriteSettingsResponse(
  final AzureDataLakeStoreWriteSettingsResponse value,
) extends IcebergSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkResponseStoreSettingsUnionAsAzureFileStorageWriteSettingsResponse(
  final AzureFileStorageWriteSettingsResponse value,
) extends IcebergSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkResponseStoreSettingsUnionAsFileServerWriteSettingsResponse(
  final FileServerWriteSettingsResponse value,
) extends IcebergSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkResponseStoreSettingsUnionAsLakeHouseWriteSettingsResponse(
  final LakeHouseWriteSettingsResponse value,
) extends IcebergSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseWriteSettings',
    ...value.toMap(),
  };
}

final class const IcebergSinkResponseStoreSettingsUnionAsSftpWriteSettingsResponse(
  final SftpWriteSettingsResponse value,
) extends IcebergSinkResponseStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpWriteSettings',
    ...value.toMap(),
  };
}
