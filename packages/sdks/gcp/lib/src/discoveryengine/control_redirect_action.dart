// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ControlRedirectAction({
  /// The URI to redirect to.
  required final pulumi.Input<String> redirectUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'redirectUri': redirectUri};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      redirectUri: pulumi.decodeInput(map['redirectUri'], pulumi.decodeString),
    );
  }
}
