import 'package:pulumi/pulumi.dart' as pulumi;

import 'tar_gzip_read_settings.dart';
import 'tar_read_settings.dart';
import 'zip_deflate_read_settings.dart';

/// Binary read settings.
class const BinaryReadSettings({
  /// Compression settings.
  final pulumi.Input<dynamic>? compressionProperties,

  /// The read setting type.
  /// Expected value is 'BinaryReadSettings'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [compressionProperties].
  pulumi.Output<BinaryReadSettingsCompressionPropertiesUnion?>?
  get compressionPropertiesValue => switch (compressionProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<BinaryReadSettingsCompressionPropertiesUnion?>(
        input,
        (value) => value == null
            ? null
            : BinaryReadSettingsCompressionPropertiesUnion.fromValue(value),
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
sealed class BinaryReadSettingsCompressionPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BinaryReadSettingsCompressionPropertiesUnion item => item,
    TarGZipReadSettings item =>
      BinaryReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(item),
    TarReadSettings item =>
      BinaryReadSettingsCompressionPropertiesUnionAsTarReadSettings(item),
    ZipDeflateReadSettings item =>
      BinaryReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      BinaryReadSettingsCompressionPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid BinaryReadSettingsCompressionPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'TarGZipReadSettings' =>
      BinaryReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(
        TarGZipReadSettings.fromMap(map),
      ),
    'TarReadSettings' =>
      BinaryReadSettingsCompressionPropertiesUnionAsTarReadSettings(
        TarReadSettings.fromMap(map),
      ),
    'ZipDeflateReadSettings' =>
      BinaryReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
        ZipDeflateReadSettings.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown BinaryReadSettingsCompressionPropertiesUnion discriminator',
    ),
  };
}

final class const BinaryReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(
  final TarGZipReadSettings value,
) extends BinaryReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TarGZipReadSettings',
    ...value.toMap(),
  };
}

final class const BinaryReadSettingsCompressionPropertiesUnionAsTarReadSettings(
  final TarReadSettings value,
) extends BinaryReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TarReadSettings', ...value.toMap()};
}

final class const BinaryReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
  final ZipDeflateReadSettings value,
) extends BinaryReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ZipDeflateReadSettings',
    ...value.toMap(),
  };
}
