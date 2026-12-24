// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolOpenApiSpecAuthenticationServiceAgentAuthConfig({
  /// Optional. Indicate the auth token type generated from the Dialogflow service agent.
  /// The generated token is sent in the Authorization header.
  /// Possible values are: `ID_TOKEN`, `ACCESS_TOKEN`.
  final pulumi.Input<String?>? serviceAgentAuth,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'serviceAgentAuth': ?serviceAgentAuth};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      serviceAgentAuth: pulumi.decodeOptionalInput(
        map['serviceAgentAuth'],
        pulumi.decodeString,
      ),
    );
  }
}
