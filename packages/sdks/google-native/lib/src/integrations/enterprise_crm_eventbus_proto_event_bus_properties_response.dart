// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_property_entry_response.dart';

/// LINT.IfChange This message is used for storing key value pair properties for each Event / Task in the EventBus.
class const EnterpriseCrmEventbusProtoEventBusPropertiesResponse({
  /// An unordered list of property entries.
  required final pulumi.Input<
    List<EnterpriseCrmEventbusProtoPropertyEntryResponse>
  >
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'properties':
          pulumi.Input.mapInputValue<
            List<EnterpriseCrmEventbusProtoPropertyEntryResponse>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoPropertyEntryResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoPropertyEntryResponse.fromMap,
        ),
      ),
    );
  }
}
