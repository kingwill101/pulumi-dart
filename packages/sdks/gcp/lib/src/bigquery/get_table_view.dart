// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetTableView({
  /// A query that BigQuery executes when the view is referenced.
  required final pulumi.Input<String> query,

  /// Specifies whether to use BigQuery's legacy SQL for this view. If set to false, the view will use BigQuery's standard SQL
  required final pulumi.Input<bool> useLegacySql,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'query': query, 'useLegacySql': useLegacySql};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      query: pulumi.decodeInput(map['query'], pulumi.decodeString),
      useLegacySql: pulumi.decodeInput(map['useLegacySql'], pulumi.decodeBool),
    );
  }
}
