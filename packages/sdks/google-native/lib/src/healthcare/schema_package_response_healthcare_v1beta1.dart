// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'hl7_schema_config_response_healthcare_v1beta1.dart';
import 'hl7_types_config_response_healthcare_v1beta1.dart';

/// A schema package contains a set of schemas and type definitions.
class const SchemaPackageResponseHealthcareV1beta1({
  /// Flag to ignore all min_occurs restrictions in the schema. This means that incoming messages can omit any group, segment, field, component, or subcomponent.
  required final pulumi.Input<bool> ignoreMinOccurs,

  /// Schema configs that are layered based on their VersionSources that match the incoming message. Schema configs present in higher indices override those in lower indices with the same message type and trigger event if their VersionSources all match an incoming message.
  required final pulumi.Input<List<Hl7SchemaConfigResponseHealthcareV1beta1>>
  schemas,

  /// Determines how messages that fail to parse are handled.
  required final pulumi.Input<String> schematizedParsingType,

  /// Schema type definitions that are layered based on their VersionSources that match the incoming message. Type definitions present in higher indices override those in lower indices with the same type name if their VersionSources all match an incoming message.
  required final pulumi.Input<List<Hl7TypesConfigResponseHealthcareV1beta1>>
  types,

  /// Determines how unexpected segments (segments not matched to the schema) are handled.
  required final pulumi.Input<String> unexpectedSegmentHandling,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ignoreMinOccurs': ignoreMinOccurs,
      'schemas':
          pulumi.Input.mapInputValue<
            List<Hl7SchemaConfigResponseHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            schemas,
            (value) =>
                pulumi.Input.encodeList<
                  Hl7SchemaConfigResponseHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'schematizedParsingType': schematizedParsingType,
      'types':
          pulumi.Input.mapInputValue<
            List<Hl7TypesConfigResponseHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            types,
            (value) =>
                pulumi.Input.encodeList<
                  Hl7TypesConfigResponseHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'unexpectedSegmentHandling': unexpectedSegmentHandling,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ignoreMinOccurs: pulumi.decodeInput(
        map['ignoreMinOccurs'],
        pulumi.decodeBool,
      ),
      schemas: pulumi.decodeInput(
        map['schemas'],
        (value) => pulumi.decodeObjectList(
          value,
          Hl7SchemaConfigResponseHealthcareV1beta1.fromMap,
        ),
      ),
      schematizedParsingType: pulumi.decodeInput(
        map['schematizedParsingType'],
        pulumi.decodeString,
      ),
      types: pulumi.decodeInput(
        map['types'],
        (value) => pulumi.decodeObjectList(
          value,
          Hl7TypesConfigResponseHealthcareV1beta1.fromMap,
        ),
      ),
      unexpectedSegmentHandling: pulumi.decodeInput(
        map['unexpectedSegmentHandling'],
        pulumi.decodeString,
      ),
    );
  }
}
