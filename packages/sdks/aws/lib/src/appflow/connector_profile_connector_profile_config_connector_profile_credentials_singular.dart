// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsSingular({
  /// Unique alphanumeric identifier used to authenticate a user, developer, or calling program to your API.
  required final pulumi.Input<String> apiKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiKey': apiKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString));
  }
}
