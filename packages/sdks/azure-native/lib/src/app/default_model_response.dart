// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Default AI model configuration
class const DefaultModelResponse({
  /// Model name (e.g., gpt-5, claude-opus-4-5, claude-sonnet-4-5)
  final pulumi.Input<String?>? name,

  /// AI provider name (e.g., MicrosoftFoundry, Anthropic)
  final pulumi.Input<String?>? provider,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'name': ?name, 'provider': ?provider};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      provider: pulumi.decodeOptionalInput(
        map['provider'],
        pulumi.decodeString,
      ),
    );
  }
}
