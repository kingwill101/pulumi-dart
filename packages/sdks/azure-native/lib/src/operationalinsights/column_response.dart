// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Table column.
class const ColumnResponse({
  /// Column data type logical hint.
  final pulumi.Input<String?>? dataTypeHint,

  /// Column description.
  final pulumi.Input<String?>? description,

  /// Column display name. Can be set at creation time; after creation, updates must either match column name or set to null/empty. If not provided, defaults to column name.
  final pulumi.Input<String?>? displayName,

  /// Is displayed by default.
  required final pulumi.Input<bool> isDefaultDisplay,

  /// Is column hidden.
  required final pulumi.Input<bool> isHidden,

  /// Column name.
  final pulumi.Input<String?>? name,

  /// Column data type.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataTypeHint': ?dataTypeHint,
      'description': ?description,
      'displayName': ?displayName,
      'isDefaultDisplay': isDefaultDisplay,
      'isHidden': isHidden,
      'name': ?name,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataTypeHint: pulumi.decodeOptionalInput(
        map['dataTypeHint'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      isDefaultDisplay: pulumi.decodeInput(
        map['isDefaultDisplay'],
        pulumi.decodeBool,
      ),
      isHidden: pulumi.decodeInput(map['isHidden'], pulumi.decodeBool),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
