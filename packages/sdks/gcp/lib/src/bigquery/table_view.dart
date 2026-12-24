// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const TableView({
  /// A query that BigQuery executes when the view is referenced.
  required final pulumi.Input<String> query,

  /// Specifies whether to use BigQuery's legacy SQL for this view.
  /// If set to `false`, the view will use BigQuery's standard SQL. If set to
  /// `true`, the view will use BigQuery's legacy SQL. If unset, the API will
  /// interpret it as a `true` and assumes the legacy SQL dialect for its query
  /// according to the [API documentation](https://cloud.google.com/bigquery/docs/reference/rest/v2/tables#ViewDefinition).
  /// &gt; **Note**: Starting in provider version `7.0.0`, no default value is
  /// provided for this field unless explicitly set in the configuration.
  final pulumi.Input<bool?>? useLegacySql,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'query': query, 'useLegacySql': ?useLegacySql};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      useLegacySql: pulumi.decodeOptionalInput(
        map['useLegacySql'],
        pulumi.decodeBool,
      ),
    );
  }
}
