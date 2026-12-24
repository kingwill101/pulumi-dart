// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parser_config_version.dart';
import 'schema_package.dart';

/// The configuration for the parser. It determines how the server parses the messages.
class const ParserConfig({
  /// Determines whether messages with no header are allowed.
  final pulumi.Input<bool?>? allowNullHeader,

  /// Schemas used to parse messages in this store, if schematized parsing is desired.
  final pulumi.Input<SchemaPackage?>? schema,

  /// Byte(s) to use as the segment terminator. If this is unset, '\r' is used as segment terminator, matching the HL7 version 2 specification.
  final pulumi.Input<String?>? segmentTerminator,

  /// Immutable. Determines the version of both the default parser to be used when `schema` is not given, as well as the schematized parser used when `schema` is specified. This field is immutable after HL7v2 store creation.
  final pulumi.Input<ParserConfigVersion?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNullHeader': ?allowNullHeader,
      'schema':
          ?pulumi.Input.mapOptionalInputValue<
            SchemaPackage,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'segmentTerminator': ?segmentTerminator,
      'version':
          ?pulumi.Input.mapOptionalInputValue<ParserConfigVersion, String>(
            version,
            (value) => value.wireValue,
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNullHeader: pulumi.decodeOptionalInput(
        map['allowNullHeader'],
        pulumi.decodeBool,
      ),
      schema: pulumi.decodeOptionalObjectInput(
        map['schema'],
        SchemaPackage.fromMap,
      ),
      segmentTerminator: pulumi.decodeOptionalInput(
        map['segmentTerminator'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeEnumOptionalInput(
        map['version'],
        ParserConfigVersion.fromValue,
      ),
    );
  }
}
