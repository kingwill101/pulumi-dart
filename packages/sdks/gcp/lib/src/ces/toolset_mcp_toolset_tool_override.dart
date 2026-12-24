// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolsetMcpToolsetToolOverride({
  /// The description override for the tool.
  final pulumi.Input<String?>? descriptionOverride,

  /// The name override for the tool.
  final pulumi.Input<String?>? nameOverride,

  /// The name of the tool to be overridden.
  required final pulumi.Input<String> tool,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'descriptionOverride': ?descriptionOverride,
      'nameOverride': ?nameOverride,
      'tool': tool,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      descriptionOverride: pulumi.decodeOptionalInput(
        map['descriptionOverride'],
        pulumi.decodeString,
      ),
      nameOverride: pulumi.decodeOptionalInput(
        map['nameOverride'],
        pulumi.decodeString,
      ),
      tool: pulumi.decodeInput(map['tool'], pulumi.decodeString),
    );
  }
}
