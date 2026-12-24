// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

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
