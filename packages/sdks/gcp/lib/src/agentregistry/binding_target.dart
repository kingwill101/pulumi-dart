// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const BindingTarget({
  /// The identifier of the target Agent, MCP Server, or Endpoint. Format:
  /// * `urn:agent:{publisher}:{namespace}:{name}`
  /// * `urn:mcp:{publisher}:{namespace}:{name}`
  /// * `urn:endpoint:{publisher}:{namespace}:{name}`
  required final pulumi.Input<String> identifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'identifier': identifier};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      identifier: pulumi.decodeInput(map['identifier'], pulumi.decodeString),
    );
  }
}
