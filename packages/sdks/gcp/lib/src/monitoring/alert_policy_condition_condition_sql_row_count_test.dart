// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AlertPolicyConditionConditionSqlRowCountTest({
  /// The comparison to apply between the time series
  /// (indicated by filter and aggregation) and the
  /// threshold (indicated by threshold_value). The
  /// comparison is applied on each time series, with
  /// the time series on the left-hand side and the
  /// threshold on the right-hand side.
  /// The Cloud Monitoring API only supports
  /// `COMPARISON_LT` and `COMPARISON_GT` for SQL
  /// row-count thresholds; the other values are kept
  /// in the schema for backward compatibility with
  /// imported state but will be rejected by the API.
  /// See
  /// https://cloud.google.com/monitoring/api/ref_v3/rest/v3/projects.alertPolicies#MetricThreshold.
  /// Possible values are: `COMPARISON_GT`, `COMPARISON_GE`, `COMPARISON_LT`, `COMPARISON_LE`, `COMPARISON_EQ`, `COMPARISON_NE`.
  required final pulumi.Input<String> comparison,

  /// The value against which to compare the row count.
  required final pulumi.Input<int> threshold,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'comparison': comparison, 'threshold': threshold};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      comparison: pulumi.decodeInput(map['comparison'], pulumi.decodeString),
      threshold: pulumi.decodeInput(map['threshold'], pulumi.decodeInt),
    );
  }
}
