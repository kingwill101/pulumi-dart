// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AiLogicConfigTrafficFilter({
  /// Only allows users to use AI Logic via prompt templates for this project.
  /// If true, only calls using server templates are permitted.
  final pulumi.Input<bool?>? templateOnly,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'templateOnly': ?templateOnly};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      templateOnly: pulumi.decodeOptionalInput(
        map['templateOnly'],
        pulumi.decodeBool,
      ),
    );
  }
}
