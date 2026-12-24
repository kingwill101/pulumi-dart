// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsDynatrace({
  /// API token used by the Dynatrace API to authenticate various API calls.
  required final pulumi.Input<String> apiToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'apiToken': apiToken};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiToken: pulumi.decodeInput(map['apiToken'], pulumi.decodeString),
    );
  }
}
