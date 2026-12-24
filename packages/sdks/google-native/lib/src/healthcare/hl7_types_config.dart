// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'type.dart';
import 'version_source.dart';

/// Root config for HL7v2 datatype definitions for a specific HL7v2 version.
class const Hl7TypesConfig({
  /// The HL7v2 type definitions.
  final pulumi.Input<List<Type>?>? type,

  /// The version selectors that this config applies to. A message must match ALL version sources to apply.
  final pulumi.Input<List<VersionSource>?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'type':
          ?pulumi.Input.mapOptionalInputValue<
            List<Type>,
            List<Map<String, dynamic>>
          >(
            type,
            (value) => pulumi.Input.encodeList<Type, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'version':
          ?pulumi.Input.mapOptionalInputValue<
            List<VersionSource>,
            List<Map<String, dynamic>>
          >(
            version,
            (value) =>
                pulumi.Input.encodeList<VersionSource, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      type: pulumi.decodeOptionalInput(
        map['type'],
        (value) => pulumi.decodeObjectList(value, Type.fromMap),
      ),
      version: pulumi.decodeOptionalInput(
        map['version'],
        (value) => pulumi.decodeObjectList(value, VersionSource.fromMap),
      ),
    );
  }
}
