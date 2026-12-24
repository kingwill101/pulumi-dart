// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'web_acl_logging_configuration_logging_filter_filter.dart';

class const WebAclLoggingConfigurationLoggingFilter({
  /// Default handling for logs that don't match any of the specified filtering conditions. Valid values for `defaultBehavior` are `KEEP` or `DROP`.
  required final pulumi.Input<String> defaultBehavior,

  /// Filter(s) that you want to apply to the logs. See `filter` Block below for more details.
  required final pulumi.Input<
    List<WebAclLoggingConfigurationLoggingFilterFilter>
  >
  filters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultBehavior': defaultBehavior,
      'filters':
          pulumi.Input.mapInputValue<
            List<WebAclLoggingConfigurationLoggingFilterFilter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  WebAclLoggingConfigurationLoggingFilterFilter,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultBehavior: pulumi.decodeInput(
        map['defaultBehavior'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          WebAclLoggingConfigurationLoggingFilterFilter.fromMap,
        ),
      ),
    );
  }
}
