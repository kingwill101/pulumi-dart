// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsTrendmicro({
  /// Secret Access Key portion of the credentials.
  required final pulumi.Input<String> apiSecretKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiSecretKey': apiSecretKey};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiSecretKey: pulumi.decodeInput(
        map['apiSecretKey'],
        pulumi.decodeString,
      ),
    );
  }
}
