// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceTableMicrosoftColumn({
  /// The description of the column.
  final pulumi.Input<String?>? description,

  /// Whether the column defaults to being displayed. Defaults to `true`.
  final pulumi.Input<bool?>? displayByDefault,

  /// The display name of the column.
  final pulumi.Input<String?>? displayName,

  /// Whether the column is hidden. Defaults to `false`.
  final pulumi.Input<bool?>? hidden,

  /// The name which should be used for this column.
  required final pulumi.Input<String> name,

  /// The column data type. Possible values are `string`, `int`, `long`, `real`, `boolean`, `dateTime`, `guid`, `dynamic`.
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayByDefault': ?displayByDefault,
      'displayName': ?displayName,
      'hidden': ?hidden,
      'name': name,
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayByDefault: pulumi.decodeOptionalInput(
        map['displayByDefault'],
        pulumi.decodeBool,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      hidden: pulumi.decodeOptionalInput(map['hidden'], pulumi.decodeBool),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
