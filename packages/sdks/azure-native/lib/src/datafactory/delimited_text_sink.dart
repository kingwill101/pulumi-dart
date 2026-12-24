import 'package:pulumi/pulumi.dart' as pulumi;

import 'azure_blob_fswrite_settings.dart';
import 'azure_blob_storage_write_settings.dart';
import 'azure_data_lake_store_write_settings.dart';
import 'azure_file_storage_write_settings.dart';
import 'delimited_text_write_settings.dart';
import 'file_server_write_settings.dart';
import 'lake_house_write_settings.dart';
import 'sftp_write_settings.dart';

/// A copy activity DelimitedText sink.
class const DelimitedTextSink({
  /// If true, disable data store metrics collection. Default is false. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? disableMetricsCollection,

  /// DelimitedText format settings.
  final pulumi.Input<DelimitedTextWriteSettings?>? formatSettings,

  /// The maximum concurrent connection count for the sink data store. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? maxConcurrentConnections,

  /// Sink retry count. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? sinkRetryCount,

  /// Sink retry wait. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? sinkRetryWait,

  /// DelimitedText store settings.
  final pulumi.Input<dynamic>? storeSettings,

  /// Copy sink type.
  /// Expected value is 'DelimitedTextSink'.
  required final pulumi.Input<String> type,

  /// Write batch size. Type: integer (or Expression with resultType integer), minimum: 0.
  final pulumi.Input<dynamic>? writeBatchSize,

  /// Write batch timeout. Type: string (or Expression with resultType string), pattern: ((\d+)\.)?(\d\d):(60|([0-5][0-9])):(60|([0-5][0-9])).
  final pulumi.Input<dynamic>? writeBatchTimeout,
}) {
  /// Typed view of [storeSettings].
  pulumi.Output<DelimitedTextSinkStoreSettingsUnion?>? get storeSettingsValue =>
      switch (storeSettings) {
        null => null,
        final input =>
          pulumi.decodeUnionInput<DelimitedTextSinkStoreSettingsUnion?>(
            input,
            (value) => value == null
                ? null
                : DelimitedTextSinkStoreSettingsUnion.fromValue(value),
          ),
      };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'disableMetricsCollection': ?disableMetricsCollection,
      'formatSettings':
          ?pulumi.Input.mapOptionalInputValue<
            DelimitedTextWriteSettings,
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
        DelimitedTextWriteSettings.fromMap,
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
sealed class DelimitedTextSinkStoreSettingsUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DelimitedTextSinkStoreSettingsUnion item => item,
    AzureBlobFSWriteSettings item =>
      DelimitedTextSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(item),
    AzureBlobStorageWriteSettings item =>
      DelimitedTextSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(item),
    AzureDataLakeStoreWriteSettings item =>
      DelimitedTextSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(
        item,
      ),
    AzureFileStorageWriteSettings item =>
      DelimitedTextSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(item),
    FileServerWriteSettings item =>
      DelimitedTextSinkStoreSettingsUnionAsFileServerWriteSettings(item),
    LakeHouseWriteSettings item =>
      DelimitedTextSinkStoreSettingsUnionAsLakeHouseWriteSettings(item),
    SftpWriteSettings item =>
      DelimitedTextSinkStoreSettingsUnionAsSftpWriteSettings(item),
    Map map => pulumi.decodeObject(
      map,
      DelimitedTextSinkStoreSettingsUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DelimitedTextSinkStoreSettingsUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'AzureBlobFSWriteSettings' =>
      DelimitedTextSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(
        AzureBlobFSWriteSettings.fromMap(map),
      ),
    'AzureBlobStorageWriteSettings' =>
      DelimitedTextSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(
        AzureBlobStorageWriteSettings.fromMap(map),
      ),
    'AzureDataLakeStoreWriteSettings' =>
      DelimitedTextSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(
        AzureDataLakeStoreWriteSettings.fromMap(map),
      ),
    'AzureFileStorageWriteSettings' =>
      DelimitedTextSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(
        AzureFileStorageWriteSettings.fromMap(map),
      ),
    'FileServerWriteSettings' =>
      DelimitedTextSinkStoreSettingsUnionAsFileServerWriteSettings(
        FileServerWriteSettings.fromMap(map),
      ),
    'LakeHouseWriteSettings' =>
      DelimitedTextSinkStoreSettingsUnionAsLakeHouseWriteSettings(
        LakeHouseWriteSettings.fromMap(map),
      ),
    'SftpWriteSettings' =>
      DelimitedTextSinkStoreSettingsUnionAsSftpWriteSettings(
        SftpWriteSettings.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DelimitedTextSinkStoreSettingsUnion discriminator',
    ),
  };
}

final class const DelimitedTextSinkStoreSettingsUnionAsAzureBlobFSWriteSettings(
  final AzureBlobFSWriteSettings value,
) extends DelimitedTextSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobFSWriteSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSinkStoreSettingsUnionAsAzureBlobStorageWriteSettings(
  final AzureBlobStorageWriteSettings value,
) extends DelimitedTextSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureBlobStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSinkStoreSettingsUnionAsAzureDataLakeStoreWriteSettings(
  final AzureDataLakeStoreWriteSettings value,
) extends DelimitedTextSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureDataLakeStoreWriteSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSinkStoreSettingsUnionAsAzureFileStorageWriteSettings(
  final AzureFileStorageWriteSettings value,
) extends DelimitedTextSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'AzureFileStorageWriteSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSinkStoreSettingsUnionAsFileServerWriteSettings(
  final FileServerWriteSettings value,
) extends DelimitedTextSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'FileServerWriteSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSinkStoreSettingsUnionAsLakeHouseWriteSettings(
  final LakeHouseWriteSettings value,
) extends DelimitedTextSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'LakeHouseWriteSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextSinkStoreSettingsUnionAsSftpWriteSettings(
  final SftpWriteSettings value,
) extends DelimitedTextSinkStoreSettingsUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'SftpWriteSettings',
    ...value.toMap(),
  };
}
