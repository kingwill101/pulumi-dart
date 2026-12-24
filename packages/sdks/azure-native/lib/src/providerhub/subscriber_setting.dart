// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_rule.dart';

class const SubscriberSetting({
  /// The filter rules.
  final pulumi.Input<List<FilterRule>?>? filterRules,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filterRules':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilterRule>,
            List<Map<String, dynamic>>
          >(
            filterRules,
            (value) =>
                pulumi.Input.encodeList<FilterRule, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filterRules: pulumi.decodeOptionalInput(
        map['filterRules'],
        (value) => pulumi.decodeObjectList(value, FilterRule.fromMap),
      ),
    );
  }
}
