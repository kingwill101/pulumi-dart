// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes a BigQuery table.
class const GoogleCloudDatacatalogV1beta1BigQueryTableSpec({
  /// Spec of a BigQuery table. This field should only be populated if `table_source_type` is `BIGQUERY_TABLE`.
  final pulumi.Input<Map<String, dynamic>?>? tableSpec,

  /// Table view specification. This field should only be populated if `table_source_type` is `BIGQUERY_VIEW`.
  final pulumi.Input<Map<String, dynamic>?>? viewSpec,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'tableSpec': ?tableSpec, 'viewSpec': ?viewSpec};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tableSpec: pulumi.decodeOptionalInput(
        map['tableSpec'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      viewSpec: pulumi.decodeOptionalInput(
        map['viewSpec'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
    );
  }
}
