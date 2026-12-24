import 'package:pulumi/pulumi.dart' as pulumi;

import 'tar_gzip_read_settings_response.dart';
import 'tar_read_settings_response.dart';
import 'zip_deflate_read_settings_response.dart';

/// Binary read settings.
class const BinaryReadSettingsResponse({
  /// Compression settings.
  final pulumi.Input<dynamic>? compressionProperties,

  /// The read setting type.
  /// Expected value is 'BinaryReadSettings'.
  required final pulumi.Input<String> type,
}) {
  /// Typed view of [compressionProperties].
  pulumi.Output<BinaryReadSettingsResponseCompressionPropertiesUnion?>?
  get compressionPropertiesValue => switch (compressionProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<
        BinaryReadSettingsResponseCompressionPropertiesUnion?
      >(
        input,
        (value) => value == null
            ? null
            : BinaryReadSettingsResponseCompressionPropertiesUnion.fromValue(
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
sealed class BinaryReadSettingsResponseCompressionPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    BinaryReadSettingsResponseCompressionPropertiesUnion item => item,
    TarGZipReadSettingsResponse item =>
      BinaryReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
        item,
      ),
    TarReadSettingsResponse item =>
      BinaryReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
        item,
      ),
    ZipDeflateReadSettingsResponse item =>
      BinaryReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      BinaryReadSettingsResponseCompressionPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid BinaryReadSettingsResponseCompressionPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'TarGZipReadSettings' =>
      BinaryReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
        TarGZipReadSettingsResponse.fromMap(map),
      ),
    'TarReadSettings' =>
      BinaryReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
        TarReadSettingsResponse.fromMap(map),
      ),
    'ZipDeflateReadSettings' =>
      BinaryReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
        ZipDeflateReadSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown BinaryReadSettingsResponseCompressionPropertiesUnion discriminator',
    ),
  };
}

final class const BinaryReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
  final TarGZipReadSettingsResponse value,
) extends BinaryReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TarGZipReadSettings',
    ...value.toMap(),
  };
}

final class const BinaryReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
  final TarReadSettingsResponse value,
) extends BinaryReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TarReadSettings', ...value.toMap()};
}

final class const BinaryReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
  final ZipDeflateReadSettingsResponse value,
) extends BinaryReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ZipDeflateReadSettings',
    ...value.toMap(),
  };
}
