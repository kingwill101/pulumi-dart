// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'version_source_response_healthcare_v1beta1.dart';

/// Root config message for HL7v2 schema. This contains a schema structure of groups and segments, and filters that determine which messages to apply the schema structure to.
class const Hl7SchemaConfigResponseHealthcareV1beta1({
  /// Map from each HL7v2 message type and trigger event pair, such as ADT_A04, to its schema configuration root group.
  required final pulumi.Input<Map<String, String>> messageSchemaConfigs,

  /// Each VersionSource is tested and only if they all match is the schema used for the message.
  required final pulumi.Input<List<VersionSourceResponseHealthcareV1beta1>>
  version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageSchemaConfigs': messageSchemaConfigs,
      'version':
          pulumi.Input.mapInputValue<
            List<VersionSourceResponseHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            version,
            (value) =>
                pulumi.Input.encodeList<
                  VersionSourceResponseHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      messageSchemaConfigs: pulumi.decodeInput(
        map['messageSchemaConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeInput(
        map['version'],
        (value) => pulumi.decodeObjectList(
          value,
          VersionSourceResponseHealthcareV1beta1.fromMap,
        ),
      ),
    );
  }
}
