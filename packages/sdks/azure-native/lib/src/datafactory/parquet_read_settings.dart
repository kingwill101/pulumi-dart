import 'package:pulumi/pulumi.dart' as pulumi;

import 'tar_gzip_read_settings.dart';
import 'tar_read_settings.dart';
import 'zip_deflate_read_settings.dart';

/// Parquet read settings.
class const ParquetReadSettings({
  /// Compression settings.
  final pulumi.Input<dynamic>? compressionProperties,

  /// The read setting type.
  /// Expected value is 'ParquetReadSettings'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [compressionProperties].
  pulumi.Output<ParquetReadSettingsCompressionPropertiesUnion?>?
  get compressionPropertiesValue => switch (compressionProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<ParquetReadSettingsCompressionPropertiesUnion?>(
        input,
        (value) => value == null
            ? null
            : ParquetReadSettingsCompressionPropertiesUnion.fromValue(value),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionProperties': ?compressionProperties,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionProperties: pulumi.decodeOptionalInput(
        map['compressionProperties'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class ParquetReadSettingsCompressionPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ParquetReadSettingsCompressionPropertiesUnion item => item,
    TarGZipReadSettings item =>
      ParquetReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(item),
    TarReadSettings item =>
      ParquetReadSettingsCompressionPropertiesUnionAsTarReadSettings(item),
    ZipDeflateReadSettings item =>
      ParquetReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ParquetReadSettingsCompressionPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ParquetReadSettingsCompressionPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'TarGZipReadSettings' =>
      ParquetReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(
        TarGZipReadSettings.fromMap(map),
      ),
    'TarReadSettings' =>
      ParquetReadSettingsCompressionPropertiesUnionAsTarReadSettings(
        TarReadSettings.fromMap(map),
      ),
    'ZipDeflateReadSettings' =>
      ParquetReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
        ZipDeflateReadSettings.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ParquetReadSettingsCompressionPropertiesUnion discriminator',
    ),
  };
}

final class const ParquetReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(
  final TarGZipReadSettings value,
) extends ParquetReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TarGZipReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetReadSettingsCompressionPropertiesUnionAsTarReadSettings(
  final TarReadSettings value,
) extends ParquetReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TarReadSettings', ...value.toMap()};
}

final class const ParquetReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
  final ZipDeflateReadSettings value,
) extends ParquetReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ZipDeflateReadSettings',
    ...value.toMap(),
  };
}
