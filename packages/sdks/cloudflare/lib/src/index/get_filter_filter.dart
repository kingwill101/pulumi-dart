// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetFilterFilter({
  /// A case-insensitive string to find in the description.
  final pulumi.Input<String?>? description,

  /// A case-insensitive string to find in the expression.
  final pulumi.Input<String?>? expression,

  /// The unique identifier of the filter.
  final pulumi.Input<String?>? id,

  /// When true, indicates that the filter is currently paused.
  final pulumi.Input<bool?>? paused,

  /// The filter ref (a short reference tag) to search for. Must be an exact match.
  final pulumi.Input<String?>? ref,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'expression': ?expression,
      'id': ?id,
      'paused': ?paused,
      'ref': ?ref,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      expression: pulumi.decodeOptionalInput(
        map['expression'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      paused: pulumi.decodeOptionalInput(map['paused'], pulumi.decodeBool),
      ref: pulumi.decodeOptionalInput(map['ref'], pulumi.decodeString),
    );
  }
}
