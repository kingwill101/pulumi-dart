import 'package:pulumi/pulumi.dart' as pulumi;

import 'tar_gzip_read_settings.dart';
import 'tar_read_settings.dart';
import 'zip_deflate_read_settings.dart';

/// Xml read settings.
class const XmlReadSettings({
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
  pulumi.Output<XmlReadSettingsCompressionPropertiesUnion?>?
  get compressionPropertiesValue => switch (compressionProperties) {
    null => null,
    final input =>
      pulumi.decodeUnionInput<XmlReadSettingsCompressionPropertiesUnion?>(
        input,
        (value) => value == null
            ? null
            : XmlReadSettingsCompressionPropertiesUnion.fromValue(value),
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
sealed class XmlReadSettingsCompressionPropertiesUnion
    implements pulumi.Input<Map<String, dynamic>> {
  const new();

  Map<String, dynamic> toMap();

  @override
  pulumi.Output<Map<String, dynamic>> toOutput() =>
      pulumi.Output.create(toMap());

  factory fromValue(dynamic value) => switch (value) {
    XmlReadSettingsCompressionPropertiesUnion item => item,
    TarGZipReadSettings item =>
      XmlReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(item),
    TarReadSettings item =>
      XmlReadSettingsCompressionPropertiesUnionAsTarReadSettings(item),
    ZipDeflateReadSettings item =>
      XmlReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(item),
    Map map => pulumi.decodeObject(
      map,
      XmlReadSettingsCompressionPropertiesUnion.fromMap,
    ),
    _ => throw FormatException(
      'Invalid XmlReadSettingsCompressionPropertiesUnion value',
    ),
  };

  factory fromMap(Map<String, dynamic> map) => switch (map['type']) {
    'TarGZipReadSettings' =>
      XmlReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(
        TarGZipReadSettings.fromMap(map),
      ),
    'TarReadSettings' =>
      XmlReadSettingsCompressionPropertiesUnionAsTarReadSettings(
        TarReadSettings.fromMap(map),
      ),
    'ZipDeflateReadSettings' =>
      XmlReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
        ZipDeflateReadSettings.fromMap(map),
      ),
    _ => throw FormatException(
      'Unknown XmlReadSettingsCompressionPropertiesUnion discriminator',
    ),
  };
}

final class const XmlReadSettingsCompressionPropertiesUnionAsTarGZipReadSettings(
  final TarGZipReadSettings value,
) extends XmlReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'TarGZipReadSettings',
    ...value.toMap(),
  };
}

final class const XmlReadSettingsCompressionPropertiesUnionAsTarReadSettings(
  final TarReadSettings value,
) extends XmlReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {'type': 'TarReadSettings', ...value.toMap()};
}

final class const XmlReadSettingsCompressionPropertiesUnionAsZipDeflateReadSettings(
  final ZipDeflateReadSettings value,
) extends XmlReadSettingsCompressionPropertiesUnion {
  @override
  Map<String, dynamic> toMap() => {
    'type': 'ZipDeflateReadSettings',
    ...value.toMap(),
  };
}
