// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'type_response.dart';
import 'version_source_response.dart';

/// Root config for HL7v2 datatype definitions for a specific HL7v2 version.
class const Hl7TypesConfigResponse({
  /// The HL7v2 type definitions.
  required final pulumi.Input<List<TypeResponse>> type,

  /// The version selectors that this config applies to. A message must match ALL version sources to apply.
  required final pulumi.Input<List<VersionSourceResponse>> version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          pulumi.Input.mapInputValue<
            List<TypeResponse>,
            List<Map<String, dynamic>>
          >(
            type,
            (value) =>
                pulumi.Input.encodeList<TypeResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'version':
          pulumi.Input.mapInputValue<
            List<VersionSourceResponse>,
            List<Map<String, dynamic>>
          >(
            version,
            (value) =>
                pulumi.Input.encodeList<
                  VersionSourceResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeInput(
        map['type'],
        (value) => pulumi.decodeObjectList(value, TypeResponse.fromMap),
      ),
      version: pulumi.decodeInput(
        map['version'],
        (value) =>
            pulumi.decodeObjectList(value, VersionSourceResponse.fromMap),
      ),
    );
  }
}
