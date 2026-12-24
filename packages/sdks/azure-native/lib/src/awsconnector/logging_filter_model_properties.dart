// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'filter.dart';

/// Definition of LoggingFilterModelProperties
class const LoggingFilterModelProperties({
  /// Default handling for logs that don't match any of the specified filtering conditions.
  final pulumi.Input<dynamic>? defaultBehavior,

  /// The filters that you want to apply to the logs.
  final pulumi.Input<List<Filter>?>? filters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'defaultBehavior': ?defaultBehavior,
      'filters':
          ?pulumi.Input.mapOptionalInputValue<
            List<Filter>,
            List<Map<String, dynamic>>
          >(
            filters,
            (value) => pulumi.Input.encodeList<Filter, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      defaultBehavior: pulumi.decodeOptionalInput(
        map['defaultBehavior'],
        (value) => value,
      ),
      filters: pulumi.decodeOptionalInput(
        map['filters'],
        (value) => pulumi.decodeObjectList(value, Filter.fromMap),
      ),
    );
  }
}
