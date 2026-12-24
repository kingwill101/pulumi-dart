// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'column_response.dart';

/// Table's schema.
class const SchemaResponse({
  /// Table category.
  required final pulumi.Input<List<String>> categories,

  /// A list of table custom columns.
  final pulumi.Input<List<ColumnResponse>?>? columns,

  /// Table description.
  final pulumi.Input<String?>? description,

  /// Table display name.
  final pulumi.Input<String?>? displayName,

  /// Table labels.
  required final pulumi.Input<List<String>> labels,

  /// Table name.
  final pulumi.Input<String?>? name,

  /// List of solutions the table is affiliated with
  required final pulumi.Input<List<String>> solutions,

  /// Table's creator.
  required final pulumi.Input<String> source,

  /// A list of table standard columns.
  required final pulumi.Input<List<ColumnResponse>> standardColumns,

  /// The subtype describes what APIs can be used to interact with the table, and what features are available against it.
  required final pulumi.Input<String> tableSubType,

  /// Table's creator.
  required final pulumi.Input<String> tableType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'categories': categories,
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<ColumnResponse>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) =>
                pulumi.Input.encodeList<ColumnResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'description': ?description,
      'displayName': ?displayName,
      'labels': labels,
      'name': ?name,
      'solutions': solutions,
      'source': source,
      'standardColumns':
          pulumi.Input.mapInputValue<
            List<ColumnResponse>,
            List<Map<String, dynamic>>
          >(
            standardColumns,
            (value) =>
                pulumi.Input.encodeList<ColumnResponse, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'tableSubType': tableSubType,
      'tableType': tableType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      categories: pulumi.decodeInput(
        map['categories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(value, ColumnResponse.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      labels: pulumi.decodeInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      solutions: pulumi.decodeInput(
        map['solutions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      source: pulumi.decodeInput(map['source'], pulumi.decodeString),
      standardColumns: pulumi.decodeInput(
        map['standardColumns'],
        (value) => pulumi.decodeObjectList(value, ColumnResponse.fromMap),
      ),
      tableSubType: pulumi.decodeInput(
        map['tableSubType'],
        pulumi.decodeString,
      ),
      tableType: pulumi.decodeInput(map['tableType'], pulumi.decodeString),
    );
  }
}
