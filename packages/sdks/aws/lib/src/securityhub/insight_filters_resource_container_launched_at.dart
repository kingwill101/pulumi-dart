// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'insight_filters_resource_container_launched_at_date_range.dart';

class const InsightFiltersResourceContainerLaunchedAt({
  /// A configuration block of the date range for the date filter. See dateRange below for more details.
  final pulumi.Input<InsightFiltersResourceContainerLaunchedAtDateRange?>?
  dateRange,

  /// An end date for the date filter. Required with `start` if `dateRange` is not specified.
  final pulumi.Input<String?>? end,

  /// A start date for the date filter. Required with `end` if `dateRange` is not specified.
  final pulumi.Input<String?>? start,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dateRange':
          ?pulumi.Input.mapOptionalInputValue<
            InsightFiltersResourceContainerLaunchedAtDateRange,
            Map<String, dynamic>
          >(dateRange, (value) => value.toMap()),
      'end': ?end,
      'start': ?start,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dateRange: pulumi.decodeOptionalObjectInput(
        map['dateRange'],
        InsightFiltersResourceContainerLaunchedAtDateRange.fromMap,
      ),
      end: pulumi.decodeOptionalInput(map['end'], pulumi.decodeString),
      start: pulumi.decodeOptionalInput(map['start'], pulumi.decodeString),
    );
  }
}
