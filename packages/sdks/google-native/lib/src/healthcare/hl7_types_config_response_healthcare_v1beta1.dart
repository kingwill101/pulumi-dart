// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'type_response_healthcare_v1beta1.dart';
import 'version_source_response_healthcare_v1beta1.dart';

/// Root config for HL7v2 datatype definitions for a specific HL7v2 version.
class const Hl7TypesConfigResponseHealthcareV1beta1({
  /// The HL7v2 type definitions.
  required final pulumi.Input<List<TypeResponseHealthcareV1beta1>> type,

  /// The version selectors that this config applies to. A message must match ALL version sources to apply.
  required final pulumi.Input<List<VersionSourceResponseHealthcareV1beta1>>
  version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          pulumi.Input.mapInputValue<
            List<TypeResponseHealthcareV1beta1>,
            List<Map<String, dynamic>>
          >(
            type,
            (value) =>
                pulumi.Input.encodeList<
                  TypeResponseHealthcareV1beta1,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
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
      type: pulumi.decodeInput(
        map['type'],
        (value) => pulumi.decodeObjectList(
          value,
          TypeResponseHealthcareV1beta1.fromMap,
        ),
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
