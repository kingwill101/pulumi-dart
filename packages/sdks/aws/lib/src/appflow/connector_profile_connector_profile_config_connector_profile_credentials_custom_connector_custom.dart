// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsCustomConnectorCustom({
  /// Map that holds custom authentication credentials.
  final pulumi.Input<Map<String, String>?>? credentialsMap,

  /// Custom authentication type that the connector uses.
  required final pulumi.Input<String> customAuthenticationType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'credentialsMap': ?credentialsMap,
      'customAuthenticationType': customAuthenticationType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      credentialsMap: pulumi.decodeOptionalInput(
        map['credentialsMap'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      customAuthenticationType: pulumi.decodeInput(
        map['customAuthenticationType'],
        pulumi.decodeString,
      ),
    );
  }
}
