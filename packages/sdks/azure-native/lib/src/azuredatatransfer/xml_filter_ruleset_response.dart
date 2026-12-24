// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Rules for filtering XML content using XSD schemas.
class const XmlFilterRulesetResponse({
  /// The default XML namespace used for schema validation.
  final pulumi.Input<String?>? defaultNamespace,

  /// Defines the method for referencing the xml schema.
  final pulumi.Input<String?>? reference,

  /// The inline XSD schema to be used for validation.
  final pulumi.Input<String?>? schema,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultNamespace': ?defaultNamespace,
      'reference': ?reference,
      'schema': ?schema,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultNamespace: pulumi.decodeOptionalInput(
        map['defaultNamespace'],
        pulumi.decodeString,
      ),
      reference: pulumi.decodeOptionalInput(
        map['reference'],
        pulumi.decodeString,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
    );
  }
}
