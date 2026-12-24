import 'package:pulumi/pulumi.dart' as pulumi;

import 'tar_gzip_read_settings_response.dart';
import 'tar_read_settings_response.dart';
import 'zip_deflate_read_settings_response.dart';

/// Parquet read settings.
class const ParquetReadSettingsResponse({
  /// Compression settings.
  final pulumi.Input<dynamic>? compressionProperties,

  /// The read setting type.
  /// Expected value is 'ParquetReadSettings'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [compressionProperties].
  pulumi.Output<ParquetReadSettingsResponseCompressionPropertiesUnion?>?
  get compressionPropertiesValue => switch (compressionProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        ParquetReadSettingsResponseCompressionPropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : ParquetReadSettingsResponseCompressionPropertiesUnion.fromValue(
                value,
              ),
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
sealed class ParquetReadSettingsResponseCompressionPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    ParquetReadSettingsResponseCompressionPropertiesUnion item => item,
    TarGZipReadSettingsResponse item =>
      ParquetReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
        item,
      ),
    TarReadSettingsResponse item =>
      ParquetReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
        item,
      ),
    ZipDeflateReadSettingsResponse item =>
      ParquetReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      ParquetReadSettingsResponseCompressionPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid ParquetReadSettingsResponseCompressionPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'TarGZipReadSettings' =>
      ParquetReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
        TarGZipReadSettingsResponse.fromMap(map),
      ),
    'TarReadSettings' =>
      ParquetReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
        TarReadSettingsResponse.fromMap(map),
      ),
    'ZipDeflateReadSettings' =>
      ParquetReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
        ZipDeflateReadSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown ParquetReadSettingsResponseCompressionPropertiesUnion discriminator',
    ),
  };
}

final class const ParquetReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
  final TarGZipReadSettingsResponse value,
) extends ParquetReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TarGZipReadSettings',
    ...value.toMap(),
  };
}

final class const ParquetReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
  final TarReadSettingsResponse value,
) extends ParquetReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TarReadSettings', ...value.toMap()};
}

final class const ParquetReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
  final ZipDeflateReadSettingsResponse value,
) extends ParquetReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ZipDeflateReadSettings',
    ...value.toMap(),
  };
}
