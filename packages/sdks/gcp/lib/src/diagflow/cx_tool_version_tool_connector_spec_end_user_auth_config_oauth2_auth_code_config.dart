// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const CxToolVersionToolConnectorSpecEndUserAuthConfigOauth2AuthCodeConfig({
  /// Oauth token value or parameter name to pass it through.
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
