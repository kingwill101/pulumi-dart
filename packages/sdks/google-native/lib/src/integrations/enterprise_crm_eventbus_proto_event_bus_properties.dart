// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_property_entry.dart';

/// LINT.IfChange This message is used for storing key value pair properties for each Event / Task in the EventBus.
class const EnterpriseCrmEventbusProtoEventBusProperties({
  /// An unordered list of property entries.
  final pulumi.Input<List<EnterpriseCrmEventbusProtoPropertyEntry>?>?
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseCrmEventbusProtoPropertyEntry>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoPropertyEntry,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoPropertyEntry.fromMap,
        ),
      ),
    );
  }
}
