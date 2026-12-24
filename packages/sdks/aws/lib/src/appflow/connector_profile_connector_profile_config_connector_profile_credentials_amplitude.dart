// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsAmplitude({
  /// Unique alphanumeric identifier used to authenticate a user, developer, or calling program to your API.
  required final pulumi.Input<String> apiKey,

  /// Secret Access Key portion of the credentials.
  required final pulumi.Input<String> secretKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiKey': apiKey, 'secretKey': secretKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      secretKey: pulumi.decodeInput(map['secretKey'], pulumi.decodeString),
    );
  }
}
