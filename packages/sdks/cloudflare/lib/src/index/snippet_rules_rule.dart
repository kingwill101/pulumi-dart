// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SnippetRulesRule({
  /// Provide an informative description of the rule.
  final pulumi.Input<String?>? description,

  /// Indicate whether to execute the rule.
  final pulumi.Input<bool?>? enabled,

  /// Define the expression that determines which traffic matches the rule.
  required final pulumi.Input<String> expression,

  /// Specify the unique ID of the rule.
  final pulumi.Input<String?>? id,

  /// Specify the timestamp of when the rule was last modified.
  final pulumi.Input<String?>? lastUpdated,

  /// Identify the snippet.
  required final pulumi.Input<String> snippetName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'enabled': ?enabled,
      'expression': expression,
      'id': ?id,
      'lastUpdated': ?lastUpdated,
      'snippetName': snippetName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      expression: pulumi.decodeInput(map['expression'], pulumi.decodeString),
      id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString),
      lastUpdated: pulumi.decodeOptionalInput(
        map['lastUpdated'],
        pulumi.decodeString,
      ),
      snippetName: pulumi.decodeInput(map['snippetName'], pulumi.decodeString),
    );
  }
}
