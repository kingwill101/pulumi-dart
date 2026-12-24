// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_condition_response.dart';

/// This message recursively combines constituent conditions using logical AND.
class const EnterpriseCrmEventbusProtoCombinedConditionResponse({
  /// A set of individual constituent conditions.
  required final pulumi.Input<List<EnterpriseCrmEventbusProtoConditionResponse>>
  conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          pulumi.Input.mapInputValue<
            List<EnterpriseCrmEventbusProtoConditionResponse>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoConditionResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoConditionResponse.fromMap,
        ),
      ),
    );
  }
}
