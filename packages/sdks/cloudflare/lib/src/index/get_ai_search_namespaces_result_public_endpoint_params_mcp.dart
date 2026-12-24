// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetAiSearchNamespacesResultPublicEndpointParamsMcp({
  required final pulumi.Input<String> description,

  /// Disable MCP endpoint for this public endpoint.
  required final pulumi.Input<bool> disabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'description': description, 'disabled': disabled};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      disabled: pulumi.decodeInput(map['disabled'], pulumi.decodeBool),
    );
  }
}
