// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const Hl7StoreParserConfig({
  /// Determines whether messages with no header are allowed.
  final pulumi.Input<bool?>? allowNullHeader,

  /// JSON encoded string for schemas used to parse messages in this
  /// store if schematized parsing is desired.
  final pulumi.Input<String?>? schema,

  /// Byte(s) to be used as the segment terminator. If this is unset, '\r' will be used as segment terminator.
  /// A base64-encoded string.
  final pulumi.Input<String?>? segmentTerminator,

  /// The version of the unschematized parser to be used when a custom `schema` is not set.
  /// Default value is `V1`.
  /// Possible values are: `V1`, `V2`, `V3`.
  final pulumi.Input<String?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNullHeader': ?allowNullHeader,
      'schema': ?schema,
      'segmentTerminator': ?segmentTerminator,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNullHeader: pulumi.decodeOptionalInput(
        map['allowNullHeader'],
        pulumi.decodeBool,
      ),
      schema: pulumi.decodeOptionalInput(map['schema'], pulumi.decodeString),
      segmentTerminator: pulumi.decodeOptionalInput(
        map['segmentTerminator'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
