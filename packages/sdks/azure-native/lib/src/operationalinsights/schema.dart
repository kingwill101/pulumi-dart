// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'column.dart';

/// Table's schema.
class const Schema({
  /// A list of table custom columns.
  final pulumi.Input<List<Column>?>? columns,

  /// Table description.
  final pulumi.Input<String?>? description,

  /// Table display name.
  final pulumi.Input<String?>? displayName,

  /// Table name.
  final pulumi.Input<String?>? name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'columns':
          ?pulumi.Input.mapOptionalInputValue<
            List<Column>,
            List<Map<String, dynamic>>
          >(
            columns,
            (value) => pulumi.Input.encodeList<Column, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'description': ?description,
      'displayName': ?displayName,
      'name': ?name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      columns: pulumi.decodeOptionalInput(
        map['columns'],
        (value) => pulumi.decodeObjectList(value, Column.fromMap),
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
    );
  }
}
