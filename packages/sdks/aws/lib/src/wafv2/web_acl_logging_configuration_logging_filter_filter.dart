// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_logging_configuration_logging_filter_filter_condition.dart';

class const WebAclLoggingConfigurationLoggingFilterFilter({
  /// Parameter that determines how to handle logs that meet the conditions and requirements of the filter. The valid values for `behavior` are `KEEP` or `DROP`.
  required final pulumi.Input<String> behavior,

  /// Match condition(s) for the filter. See `condition` Block below for more details.
  required final pulumi.Input<
    List<WebAclLoggingConfigurationLoggingFilterFilterCondition>
  >
  conditions,

  /// Logic to apply to the filtering conditions. You can specify that a log must match all conditions or at least one condition in order to satisfy the filter. Valid values for `requirement` are `MEETS_ALL` or `MEETS_ANY`.
  required final pulumi.Input<String> requirement,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'behavior': behavior,
      'conditions':
          pulumi.Input.mapInputValue<
            List<WebAclLoggingConfigurationLoggingFilterFilterCondition>,
            List<Map<String, dynamic>>
          >(
            conditions,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclLoggingConfigurationLoggingFilterFilterCondition,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'requirement': requirement,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      behavior: pulumi.decodeInput(map['behavior'], pulumi.decodeString),
      conditions: pulumi.decodeInput(
        map['conditions'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclLoggingConfigurationLoggingFilterFilterCondition.fromMap,
        ),
      ),
      requirement: pulumi.decodeInput(map['requirement'], pulumi.decodeString),
    );
  }
}
