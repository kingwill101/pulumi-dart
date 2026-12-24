import 'package:pulumi/pulumi.dart' as pulumi;

import 'tar_gzip_read_settings.dart';
import 'tar_read_settings.dart';
import 'zip_deflate_read_settings.dart';

/// Delimited text read settings.
class const DelimitedTextReadSettings({
  /// Compression settings.
  final pulumi.Input<dynamic>? compressionProperties,

  /// Indicates the number of non-empty rows to skip when reading data from input files. Type: integer (or Expression with resultType integer).
  final pulumi.Input<dynamic>? skipLineCount,

  /// The read setting type.
  /// Expected value is 'DelimitedTextReadSettings'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [compressionProperties].
  pulumi.Output<DelimitedTextReadSettingsCompressionPropertiesUnion?>?
  get compressionPropertiesValue => switch (compressionProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        DelimitedTextReadSettingsCompressionPropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : DelimitedTextReadSettingsCompressionPropertiesUnion.fromValue(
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
sealed class DelimitedTextReadSettingsCompressionPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    DelimitedTextReadSettingsCompressionPropertiesUnion item => item,
    TarGZipReadSettings item =>
      DelimitedTextReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(
        item,
      ),
    TarReadSettings item =>
      DelimitedTextReadSettingsCompressionPropertiesUnionAsTarReadSettings(
        item,
      ),
    ZipDeflateReadSettings item =>
      DelimitedTextReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      DelimitedTextReadSettingsCompressionPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid DelimitedTextReadSettingsCompressionPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'TarGZipReadSettings' =>
      DelimitedTextReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(
        TarGZipReadSettings.fromMap(map),
      ),
    'TarReadSettings' =>
      DelimitedTextReadSettingsCompressionPropertiesUnionAsTarReadSettings(
        TarReadSettings.fromMap(map),
      ),
    'ZipDeflateReadSettings' =>
      DelimitedTextReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
        ZipDeflateReadSettings.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown DelimitedTextReadSettingsCompressionPropertiesUnion discriminator',
    ),
  };
}

final class const DelimitedTextReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(
  final TarGZipReadSettings value,
) extends DelimitedTextReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TarGZipReadSettings',
    ...value.toMap(),
  };
}

final class const DelimitedTextReadSettingsCompressionPropertiesUnionAsTarReadSettings(
  final TarReadSettings value,
) extends DelimitedTextReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TarReadSettings', ...value.toMap()};
}

final class const DelimitedTextReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
  final ZipDeflateReadSettings value,
) extends DelimitedTextReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ZipDeflateReadSettings',
    ...value.toMap(),
  };
}
