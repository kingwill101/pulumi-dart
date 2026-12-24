// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AgentRemoteA2aAgentA2aConfigApiAuthenticationBearerTokenConfig({
  /// The bearer token.
  /// Must be in the format `$context.variables.&lt;name_of_variable&gt;`.
  required final pulumi.Input<String> token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'token': token};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(token: pulumi.decodeInput(map['token'], pulumi.decodeString));
  }
}
