// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'schema_package_response_healthcare_v1beta1.dart';

/// The configuration for the parser. It determines how the server parses the messages.
class const ParserConfigResponseHealthcareV1beta1({
  /// Determines whether messages with no header are allowed.
  required final pulumi.Input<bool> allowNullHeader,

  /// Schemas used to parse messages in this store, if schematized parsing is desired.
  required final pulumi.Input<SchemaPackageResponseHealthcareV1beta1> schema,

  /// Byte(s) to use as the segment terminator. If this is unset, '\r' is used as segment terminator, matching the HL7 version 2 specification.
  required final pulumi.Input<String> segmentTerminator,

  /// Immutable. Determines the version of both the default parser to be used when `schema` is not given, as well as the schematized parser used when `schema` is specified. This field is immutable after HL7v2 store creation.
  required final pulumi.Input<String> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowNullHeader': allowNullHeader,
      'schema':
          pulumi.Input.mapInputValue<
            SchemaPackageResponseHealthcareV1beta1,
            Map<String, dynamic>
          >(schema, (value) => value.toMap()),
      'segmentTerminator': segmentTerminator,
      'version': version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowNullHeader: pulumi.decodeInput(
        map['allowNullHeader'],
        pulumi.decodeBool,
      ),
      schema: pulumi.decodeObjectInput(
        map['schema'],
        SchemaPackageResponseHealthcareV1beta1.fromMap,
      ),
      segmentTerminator: pulumi.decodeInput(
        map['segmentTerminator'],
        pulumi.decodeString,
      ),
      version: pulumi.decodeInput(map['version'], pulumi.decodeString),
    );
  }
}
