import 'package:pulumi/pulumi.dart' as pulumi;

import 'tar_gzip_read_settings_response.dart';
import 'tar_read_settings_response.dart';
import 'zip_deflate_read_settings_response.dart';

/// Xml read settings.
class const XmlReadSettingsResponse({
  /// Compression settings.
  final pulumi.Input<dynamic>? compressionProperties,

  /// Indicates whether type detection is enabled when reading the xml files. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? detectDataType,

  /// Namespace uri to prefix mappings to override the prefixes in column names when namespace is enabled, if no prefix is defined for a namespace uri, the prefix of xml element/attribute name in the xml data file will be used. Example: "{"http://www.example.com/xml":"prefix"}" Type: object (or Expression with resultType object).
  final pulumi.Input<dynamic>? namespacePrefixes,

  /// Indicates whether namespace is enabled when reading the xml files. Type: boolean (or Expression with resultType boolean).
  final pulumi.Input<dynamic>? namespaces,

  /// The read setting type.
  /// Expected value is 'XmlReadSettings'.
  required final pulumi.Input<String> type,

  /// Indicates what validation method is used when reading the xml files. Allowed values: 'none', 'xsd', or 'dtd'. Type: string (or Expression with resultType string).
  final pulumi.Input<dynamic>? validationMode,
}) {
  /// Typed view of [compressionProperties].
  pulumi.Output<XmlReadSettingsResponseCompressionPropertiesUnion?>?
  get compressionPropertiesValue => switch (compressionProperties) {
    null => null,
    final input =>
      pulumi
          .decodeUnionInput<XmlReadSettingsResponseCompressionPropertiesUnion?>(
            input,
            (value) => value == null
                ? null
                : XmlReadSettingsResponseCompressionPropertiesUnion.fromValue(
                    value,
                  ),
          ),
  };

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'compressionProperties': ?compressionProperties,
      'detectDataType': ?detectDataType,
      'namespacePrefixes': ?namespacePrefixes,
      'namespaces': ?namespaces,
      'type': type,
      'validationMode': ?validationMode,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      compressionProperties: pulumi.decodeOptionalInput(
        map['compressionProperties'],
        (value) => value,
      ),
      detectDataType: pulumi.decodeOptionalInput(
        map['detectDataType'],
        (value) => value,
      ),
      namespacePrefixes: pulumi.decodeOptionalInput(
        map['namespacePrefixes'],
        (value) => value,
      ),
      namespaces: pulumi.decodeOptionalInput(
        map['namespaces'],
        (value) => value,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      validationMode: pulumi.decodeOptionalInput(
        map['validationMode'],
        (value) => value,
      ),
    );
  }
}

/// Typed variants selected by the 'type' wire property.
sealed class XmlReadSettingsResponseCompressionPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    XmlReadSettingsResponseCompressionPropertiesUnion item => item,
    TarGZipReadSettingsResponse item =>
      XmlReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
        item,
      ),
    TarReadSettingsResponse item =>
      XmlReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
        item,
      ),
    ZipDeflateReadSettingsResponse item =>
      XmlReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
        item,
      ),
    Map map => pulumi.decodeObject(
      map,
      XmlReadSettingsResponseCompressionPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid XmlReadSettingsResponseCompressionPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'TarGZipReadSettings' =>
      XmlReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
        TarGZipReadSettingsResponse.fromMap(map),
      ),
    'TarReadSettings' =>
      XmlReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
        TarReadSettingsResponse.fromMap(map),
      ),
    'ZipDeflateReadSettings' =>
      XmlReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
        ZipDeflateReadSettingsResponse.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown XmlReadSettingsResponseCompressionPropertiesUnion discriminator',
    ),
  };
}

final class const XmlReadSettingsResponseCompressionPropertiesUnionAsTarGZipReadSettingsResponse(
  final TarGZipReadSettingsResponse value,
) extends XmlReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TarGZipReadSettings',
    ...value.toMap(),
  };
}

final class const XmlReadSettingsResponseCompressionPropertiesUnionAsTarReadSettingsResponse(
  final TarReadSettingsResponse value,
) extends XmlReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TarReadSettings', ...value.toMap()};
}

final class const XmlReadSettingsResponseCompressionPropertiesUnionAsZipDeflateReadSettingsResponse(
  final ZipDeflateReadSettingsResponse value,
) extends XmlReadSettingsResponseCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ZipDeflateReadSettings',
    ...value.toMap(),
  };
}
