// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'enterprise_crm_eventbus_proto_condition.dart';

/// This message recursively combines constituent conditions using logical AND.
class const EnterpriseCrmEventbusProtoCombinedCondition({
  /// A set of individual constituent conditions.
  final pulumi.Input<List<EnterpriseCrmEventbusProtoCondition>?>? conditions,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'conditions':
          ?pulumi.Input.mapOptionalInputValue<
            List<EnterpriseCrmEventbusProtoCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  EnterpriseCrmEventbusProtoCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      conditions: pulumi.decodeOptionalInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          EnterpriseCrmEventbusProtoCondition.fromMap,
        ),
      ),
    );
  }
}
