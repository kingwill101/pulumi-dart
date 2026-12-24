// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'saved_query_logging_query_summary_field.dart';

class const SavedQueryLoggingQuery({
  /// An [advanced logs filter](https://cloud.google.com/logging/docs/view/advanced-filters) which
  /// is used to match log entries.
  required final pulumi.Input<String> filter,

  /// Characters will be counted from the end of the string.
  final pulumi.Input<int?>? summaryFieldEnd,

  /// Characters will be counted from the start of the string.
  final pulumi.Input<int?>? summaryFieldStart,

  /// The names of the fields to display in the summary.
  /// Structure is documented below.
  final pulumi.Input<List<SavedQueryLoggingQuerySummaryField>?>? summaryFields,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'filter': filter,
      'summaryFieldEnd': ?summaryFieldEnd,
      'summaryFieldStart': ?summaryFieldStart,
      'summaryFields':
          ?pulumi.Input.mapOptionalInputValue<
            List<SavedQueryLoggingQuerySummaryField>,
            List<Map<String, dynamic>>
          >(
            summaryFields,
            (value) =>
                pulumi.Input.encodeList<
                  SavedQueryLoggingQuerySummaryField,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      filter: pulumi.decodeInput(map['filter'], pulumi.decodeString),
      summaryFieldEnd: pulumi.decodeOptionalInput(
        map['summaryFieldEnd'],
        pulumi.decodeInt,
      ),
      summaryFieldStart: pulumi.decodeOptionalInput(
        map['summaryFieldStart'],
        pulumi.decodeInt,
      ),
      summaryFields: pulumi.decodeOptionalInput(
        map['summaryFields'],
        (value) => pulumi.decodeObjectList(
          value,
          SavedQueryLoggingQuerySummaryField.fromMap,
        ),
      ),
    );
  }
}
