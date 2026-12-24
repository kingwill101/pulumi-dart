import 'package:pulumi/pulumi.dart' as pulumi;

import 'tar_gzip_read_settings.dart';
import 'tar_read_settings.dart';
import 'zip_deflate_read_settings.dart';

/// Json read settings.
class const JsonReadSettings({
  /// Compression settings.
  final pulumi.Input<dynamic>? compressionProperties,

  /// The read setting type.
  /// Expected value is 'JsonReadSettings'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [compressionProperties].
  pulumi.Output<JsonReadSettingsCompressionPropertiesUnion?>?
  get compressionPropertiesValue => switch (compressionProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<JsonReadSettingsCompressionPropertiesUnion?>(
        input,
        (value) => value == null
            ? null
            : JsonReadSettingsCompressionPropertiesUnion.fromValue(value),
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
sealed class JsonReadSettingsCompressionPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JsonReadSettingsCompressionPropertiesUnion item => item,
    TarGZipReadSettings item =>
      JsonReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(item),
    TarReadSettings item =>
      JsonReadSettingsCompressionPropertiesUnionAsTarReadSettings(item),
    ZipDeflateReadSettings item =>
      JsonReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(item),
    Map map => pulumi.decodeObject(
      map,
      JsonReadSettingsCompressionPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid JsonReadSettingsCompressionPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'TarGZipReadSettings' =>
      JsonReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(
        TarGZipReadSettings.fromMap(map),
      ),
    'TarReadSettings' =>
      JsonReadSettingsCompressionPropertiesUnionAsTarReadSettings(
        TarReadSettings.fromMap(map),
      ),
    'ZipDeflateReadSettings' =>
      JsonReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
        ZipDeflateReadSettings.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown JsonReadSettingsCompressionPropertiesUnion discriminator',
    ),
  };
}

final class const JsonReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(
  final TarGZipReadSettings value,
) extends JsonReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TarGZipReadSettings',
    ...value.toMap(),
  };
}

final class const JsonReadSettingsCompressionPropertiesUnionAsTarReadSettings(
  final TarReadSettings value,
) extends JsonReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TarReadSettings', ...value.toMap()};
}

final class const JsonReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
  final ZipDeflateReadSettings value,
) extends JsonReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ZipDeflateReadSettings',
    ...value.toMap(),
  };
}
