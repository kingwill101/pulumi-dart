// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'control_condition_active_time_range.dart';
import 'control_condition_query_term.dart';

class const ControlCondition({
  /// The time range when the condition is active.
  /// Structure is documented below.
  final pulumi.Input<List<ControlConditionActiveTimeRange>?>? activeTimeRanges,

  /// The regular expression that the query must match for this condition to be met.
  final pulumi.Input<String?>? queryRegex,

  /// The query terms that must be present in the search request for this condition to be met.
  /// Structure is documented below.
  final pulumi.Input<List<ControlConditionQueryTerm>?>? queryTerms,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'activeTimeRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<ControlConditionActiveTimeRange>,
            List<Map<String, dynamic>>
          >(
            activeTimeRanges,
            (value) =>
                pulumi.Input.encodeList<
                  ControlConditionActiveTimeRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'queryRegex': ?queryRegex,
      'queryTerms':
          ?pulumi.Input.mapOptionalInputValue<
            List<ControlConditionQueryTerm>,
            List<Map<String, dynamic>>
          >(
            queryTerms,
            (value) =>
                pulumi.Input.encodeList<
                  ControlConditionQueryTerm,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      activeTimeRanges: pulumi.decodeOptionalInput(
        map['activeTimeRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          ControlConditionActiveTimeRange.fromMap,
        ),
      ),
      queryRegex: pulumi.decodeOptionalInput(
        map['queryRegex'],
        pulumi.decodeString,
      ),
      queryTerms: pulumi.decodeOptionalInput(
        map['queryTerms'],
        (value) =>
            pulumi.decodeObjectList(value, ControlConditionQueryTerm.fromMap),
      ),
    );
  }
}
