// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter_wafv2_logging_configuration_response.dart';

/// Definition of LoggingFilterModelProperties
class const LoggingFilterModelPropertiesResponse({
  /// Default handling for logs that don't match any of the specified filtering conditions.
  final pulumi.Input<String?>? defaultBehavior,

  /// The filters that you want to apply to the logs.
  final pulumi.Input<List<FilterWafv2LoggingConfigurationResponse>?>? filters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultBehavior': ?defaultBehavior,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<FilterWafv2LoggingConfigurationResponse>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) =>
                pulumi.Input.encodeList<
                  FilterWafv2LoggingConfigurationResponse,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultBehavior: pulumi.decodeOptionalInput(
        map['defaultBehavior'],
        pulumi.decodeString,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(
          value,
          FilterWafv2LoggingConfigurationResponse.fromMap,
        ),
      ),
    );
  }
}
