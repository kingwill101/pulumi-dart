// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AppAuthorizationConnectionAuthRequest({
  /// Authorization code returned by the application after permission is granted in the application OAuth page (after clicking on the AuthURL).
  required final pulumi.Input<String> code,

  /// Redirect URL that is specified in the AuthURL and the application client.
  required final pulumi.Input<String> redirectUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'code': code, 'redirectUri': redirectUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      code: pulumi.decodeInput(map['code'], pulumi.decodeString),
      redirectUri: pulumi.decodeInput(map['redirectUri'], pulumi.decodeString),
    );
  }
}
