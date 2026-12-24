// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'entry_bigquery_table_spec_table_spec.dart';
import 'entry_bigquery_table_spec_view_spec.dart';

class const EntryBigqueryTableSpec({
  /// (Output)
  /// The table source type.
  final pulumi.Input<String?>? tableSourceType,

  /// (Output)
  /// Spec of a BigQuery table. This field should only be populated if tableSourceType is BIGQUERY_TABLE.
  /// Structure is documented below.
  final pulumi.Input<List<EntryBigqueryTableSpecTableSpec>?>? tableSpecs,

  /// (Output)
  /// Table view specification. This field should only be populated if tableSourceType is BIGQUERY_VIEW.
  /// Structure is documented below.
  final pulumi.Input<List<EntryBigqueryTableSpecViewSpec>?>? viewSpecs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'tableSourceType': ?tableSourceType,
      'tableSpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<EntryBigqueryTableSpecTableSpec>,
            List<Map<String, dynamic>>
          >(
            tableSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  EntryBigqueryTableSpecTableSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'viewSpecs':
          ?pulumi.Input.mapOptionalInputValue<
            List<EntryBigqueryTableSpecViewSpec>,
            List<Map<String, dynamic>>
          >(
            viewSpecs,
            (value) =>
                pulumi.Input.encodeList<
                  EntryBigqueryTableSpecViewSpec,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      tableSourceType: pulumi.decodeOptionalInput(
        map['tableSourceType'],
        pulumi.decodeString,
      ),
      tableSpecs: pulumi.decodeOptionalInput(
        map['tableSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          EntryBigqueryTableSpecTableSpec.fromMap,
        ),
      ),
      viewSpecs: pulumi.decodeOptionalInput(
        map['viewSpecs'],
        (value) => pulumi.decodeObjectList(
          value,
          EntryBigqueryTableSpecViewSpec.fromMap,
        ),
      ),
    );
  }
}
