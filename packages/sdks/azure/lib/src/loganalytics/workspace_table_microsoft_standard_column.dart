// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const WorkspaceTableMicrosoftStandardColumn({
  /// A description of the table.
  final pulumi.Input<String?>? description,

  /// Whether the column defaults to being displayed. Defaults to `true`.
  final pulumi.Input<bool?>? displayByDefault,

  /// The display name of the table.
  final pulumi.Input<String?>? displayName,

  /// Is the column hidden? Defaults to `false`.
  final pulumi.Input<bool?>? hidden,

  /// The name which should be used for this Log Analytics Workspace Table Microsoft. Possible values are `Alert`, `AppCenterError`, `ComputerGroup`, `InsightsMetrics`, `Operation` and `Usage`. Changing this forces a new Log Analytics Workspace Table Microsoft to be created.
  final pulumi.Input<String?>? name,

  /// The type of the column.
  final pulumi.Input<String?>? type,

  /// The type hint of the column.
  final pulumi.Input<String?>? typeHint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayByDefault': ?displayByDefault,
      'displayName': ?displayName,
      'hidden': ?hidden,
      'name': ?name,
      'type': ?type,
      'typeHint': ?typeHint,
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
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      typeHint: pulumi.decodeOptionalInput(
        map['typeHint'],
        pulumi.decodeString,
      ),
    );
  }
}
