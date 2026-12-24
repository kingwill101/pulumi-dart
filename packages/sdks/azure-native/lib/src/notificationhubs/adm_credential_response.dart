// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Description of a NotificationHub AdmCredential.
class const AdmCredentialResponse({
  /// Gets or sets the URL of the authorization token.
  required final pulumi.Input<String> authTokenUrl,

  /// Gets or sets the client identifier.
  required final pulumi.Input<String> clientId,

  /// Gets or sets the credential secret access key.
  required final pulumi.Input<String> clientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authTokenUrl': authTokenUrl,
      'clientId': clientId,
      'clientSecret': clientSecret,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authTokenUrl: pulumi.decodeInput(
        map['authTokenUrl'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
