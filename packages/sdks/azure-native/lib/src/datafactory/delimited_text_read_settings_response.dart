import 'package:pulumi/pulumi.dart' as pulumi;

import 'tar_gzip_read_settings_response.dart';
import 'tar_read_settings_response.dart';
import 'zip_deflate_read_settings_response.dart';

/// Delimited text read settings.
class const DelimitedTextReadSettingsResponse({
  /// Compression settings.
  final pulumi.Input<dynamic>? compressionProperties,

  /// Indicates the number of non-empty rows to skip when reading data from input files. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? skipLineCount,

  /// The read setting type.
  /// Expected value is 'DelimitedTextReadSettings'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [compressionProperties].
  pulumi.Output<DelimitedTextReadSettingsResponseCompressionPropertiesUnion?>?
  get compressionPropertiesValue => switch (compressionProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        DelimitedTextReadSettingsResponseCompressionPropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : DelimitedTextReadSettingsResponseCompressionPropertiesUnion.fromValue(
                value,
              ),
      ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionProperties': ?compressionProperties,
      'skipLineCount': ?skipLineCount,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionProperties: pulumi.decodeOptionalInput(
        map['compressionProperties'],
        (value) => value,
      ),
      skipLineCount: pulumi.decodeOptionalInput(
        map['skipLineCount'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class DelimitedTextReadSettingsResponseCompressionPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DelimitedTextReadSettingsResponseCompressionPropertiesUnion item => item,
    TarGZipReadSettingsResponse item =>
      DelimitedTextReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
        item,
      ),
    TarReadSettingsResponse item =>
      DelimitedTextReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
        item,
      ),
    ZipDeflateReadSettingsResponse item =>
      DelimitedTextReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DelimitedTextReadSettingsResponseCompressionPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DelimitedTextReadSettingsResponseCompressionPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'TarGZipReadSettings' =>
      DelimitedTextReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
        TarGZipReadSettingsResponse.fromMap(map),
      ),
    'TarReadSettings' =>
      DelimitedTextReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
        TarReadSettingsResponse.fromMap(map),
      ),
    'ZipDeflateReadSettings' =>
      DelimitedTextReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
        ZipDeflateReadSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DelimitedTextReadSettingsResponseCompressionPropertiesUnion discriminator',
    ),
  };
}

final class const DelimitedTextReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
  final TarGZipReadSettingsResponse value,
) extends DelimitedTextReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TarGZipReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
  final TarReadSettingsResponse value,
) extends DelimitedTextReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TarReadSettings', ...value.toMap()};
}

final class const DelimitedTextReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
  final ZipDeflateReadSettingsResponse value,
) extends DelimitedTextReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ZipDeflateReadSettings',
    ...value.toMap(),
  };
}
