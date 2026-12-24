// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_listener_rule_condition_query_string_value.dart';

class const GetListenerRuleConditionQueryString({
  /// Set of source IP addresses in CIDR format for Application Load Balancers
  final pulumi.Input<List<GetListenerRuleConditionQueryStringValue>?>? values,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'values':
          ?pulumi.Input.mapOptionalInputValue<
            List<GetListenerRuleConditionQueryStringValue>,
            List<Map<String, dynamic>>
          >(
            values,
            (value) =>
                pulumi.Input.encodeList<
                  GetListenerRuleConditionQueryStringValue,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      values: pulumi.decodeOptionalInput(
        map['values'],
        (value) => pulumi.decodeObjectList(
          value,
          GetListenerRuleConditionQueryStringValue.fromMap,
        ),
      ),
    );
  }
}
