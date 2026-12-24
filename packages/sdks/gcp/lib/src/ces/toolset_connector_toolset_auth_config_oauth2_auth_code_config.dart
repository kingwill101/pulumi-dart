// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ToolsetConnectorToolsetAuthConfigOauth2AuthCodeConfig({
  /// Oauth token parameter name to pass through.
  /// Must be in the format '$context.variables.&lt;name_of_variable&gt;'.
  required final pulumi.Input<String> oauthToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'oauthToken': oauthToken};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      oauthToken: pulumi.decodeInput(map['oauthToken'], pulumi.decodeString),
    );
  }
}
