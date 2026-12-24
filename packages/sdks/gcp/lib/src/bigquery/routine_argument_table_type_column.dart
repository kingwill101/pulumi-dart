// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RoutineArgumentTableTypeColumn({
  /// The name of the column.
  final pulumi.Input<String?>? name,

  /// A JSON schema for the data type of the column. Required unless argumentKind = ANY_TYPE.
  /// ~&gt;**NOTE**: Because this field expects a JSON string, any changes to the string
  /// will create a diff, even if the JSON itself hasn't changed. If the API returns
  /// a different value for the same schema, e.g. it switched the order of values
  /// or replaced STRUCT field type with RECORD field type, we currently cannot
  /// suppress the recurring diff this causes. As a workaround, we recommend using
  /// the schema as returned by the API.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'type': ?type};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
