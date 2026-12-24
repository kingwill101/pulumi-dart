// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret_response.dart';

/// Parameters to support Oauth 2.0 Client Credentials Grant Authentication. See https://tools.ietf.org/html/rfc6749#section-1.3.4 for more details.
class const Oauth2ClientCredentialsResponse({
  /// The client identifier.
  required final pulumi.Input<String> clientId,

  /// Secret version reference containing the client secret.
  required final pulumi.Input<SecretResponse> clientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': clientId,
      'clientSecret':
          pulumi.Input.mapInputValue<SecretResponse, Map<String, dynamic>>(
            clientSecret,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecret: pulumi.decodeObjectInput(
        map['clientSecret'],
        SecretResponse.fromMap,
      ),
    );
  }
}
