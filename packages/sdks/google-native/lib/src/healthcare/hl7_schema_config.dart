// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'version_source.dart';

/// Root config message for HL7v2 schema. This contains a schema structure of groups and segments, and filters that determine which messages to apply the schema structure to.
class const Hl7SchemaConfig({
  /// Map from each HL7v2 message type and trigger event pair, such as ADT_A04, to its schema configuration root group.
  final pulumi.Input<Map<String, String>?>? messageSchemaConfigs,

  /// Each VersionSource is tested and only if they all match is the schema used for the message.
  final pulumi.Input<List<VersionSource>?>? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'messageSchemaConfigs': ?messageSchemaConfigs,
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
      messageSchemaConfigs: pulumi.decodeOptionalInput(
        map['messageSchemaConfigs'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptionalInput(
        map['version'],
        (value) => pulumi.decodeObjectList(value, VersionSource.fromMap),
      ),
    );
  }
}
