// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectorProfileConnectorProfileConfigConnectorProfileCredentialsDatadog({
  /// Unique alphanumeric identifier used to authenticate a user, developer, or calling program to your API.
  required final pulumi.Input<String> apiKey,

  /// Application key, used in conjunction with your API key, that gives you full access to Datadog's programmatic API. Application keys are associated with the user account that created them and are used to log all requests made to the API.
  required final pulumi.Input<String> applicationKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': apiKey,
      'applicationKey': applicationKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeInput(map['apiKey'], pulumi.decodeString),
      applicationKey: pulumi.decodeInput(
        map['applicationKey'],
        pulumi.decodeString,
      ),
    );
  }
}
