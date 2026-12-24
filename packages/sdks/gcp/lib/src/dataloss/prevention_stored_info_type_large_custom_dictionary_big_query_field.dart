// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'prevention_stored_info_type_large_custom_dictionary_big_query_field_field.dart';
import 'prevention_stored_info_type_large_custom_dictionary_big_query_field_table.dart';

class const PreventionStoredInfoTypeLargeCustomDictionaryBigQueryField({
  /// Designated field in the BigQuery table.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionStoredInfoTypeLargeCustomDictionaryBigQueryFieldField
  >
  field,

  /// Field in a BigQuery table where each cell represents a dictionary phrase.
  /// Structure is documented below.
  required final pulumi.Input<
    PreventionStoredInfoTypeLargeCustomDictionaryBigQueryFieldTable
  >
  table,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'field':
          pulumi.Input.mapInputValue<
            PreventionStoredInfoTypeLargeCustomDictionaryBigQueryFieldField,
            Map<String, dynamic>
          >(field, (value) => value.toMap()),
      'table':
          pulumi.Input.mapInputValue<
            PreventionStoredInfoTypeLargeCustomDictionaryBigQueryFieldTable,
            Map<String, dynamic>
          >(table, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      field: pulumi.decodeObjectInput(
        map['field'],
        PreventionStoredInfoTypeLargeCustomDictionaryBigQueryFieldField.fromMap,
      ),
      table: pulumi.decodeObjectInput(
        map['table'],
        PreventionStoredInfoTypeLargeCustomDictionaryBigQueryFieldTable.fromMap,
      ),
    );
  }
}
