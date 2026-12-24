// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorApiKey({
  /// Unique alphanumeric identifier used to authenticate a user, developer, or calling program to your API.
  required final pulumi.Input<String> apiKey,

  /// Secret Access Key portion of the credentials.
  final pulumi.Input<String?>? apiSecretKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiKey': apiKey, 'apiSecretKey': ?apiSecretKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      apiSecretKey: pulumi.decodeOptionalInput(
        map['apiSecretKey'],
        pulumi.decodeString,
      ),
    );
  }
}
