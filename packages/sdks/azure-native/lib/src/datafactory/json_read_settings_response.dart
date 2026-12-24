import 'package:pulumi/pulumi.dart' as pulumi;

import 'tar_gzip_read_settings_response.dart';
import 'tar_read_settings_response.dart';
import 'zip_deflate_read_settings_response.dart';

/// Json read settings.
class const JsonReadSettingsResponse({
  /// Compression settings.
  final pulumi.Input<dynamic>? compressionProperties,

  /// The read setting type.
  /// Expected value is 'JsonReadSettings'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [compressionProperties].
  pulumi.Output<JsonReadSettingsResponseCompressionPropertiesUnion?>?
  get compressionPropertiesValue => switch (compressionProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        JsonReadSettingsResponseCompressionPropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : JsonReadSettingsResponseCompressionPropertiesUnion.fromValue(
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
sealed class JsonReadSettingsResponseCompressionPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    JsonReadSettingsResponseCompressionPropertiesUnion item => item,
    TarGZipReadSettingsResponse item =>
      JsonReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
        item,
      ),
    TarReadSettingsResponse item =>
      JsonReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
        item,
      ),
    ZipDeflateReadSettingsResponse item =>
      JsonReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      JsonReadSettingsResponseCompressionPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid JsonReadSettingsResponseCompressionPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'TarGZipReadSettings' =>
      JsonReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
        TarGZipReadSettingsResponse.fromMap(map),
      ),
    'TarReadSettings' =>
      JsonReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
        TarReadSettingsResponse.fromMap(map),
      ),
    'ZipDeflateReadSettings' =>
      JsonReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
        ZipDeflateReadSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown JsonReadSettingsResponseCompressionPropertiesUnion discriminator',
    ),
  };
}

final class const JsonReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
  final TarGZipReadSettingsResponse value,
) extends JsonReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TarGZipReadSettings',
    ...value.toMap(),
  };
}

final class const JsonReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
  final TarReadSettingsResponse value,
) extends JsonReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TarReadSettings', ...value.toMap()};
}

final class const JsonReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
  final ZipDeflateReadSettingsResponse value,
) extends JsonReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ZipDeflateReadSettings',
    ...value.toMap(),
  };
}
