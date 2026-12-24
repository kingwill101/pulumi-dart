// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const EventConnectionAuthParametersOauthClientParameters({
  /// The client ID for the credentials to use for authorization. Created and stored in AWS Secrets Manager.
  required final pulumi.Input<String> clientId,

  /// The client secret for the credentials to use for authorization. Created and stored in AWS Secrets Manager.
  required final pulumi.Input<String> clientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret': clientSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
