// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secret.dart';

/// Parameters to support Oauth 2.0 Client Credentials Grant Authentication. See https://tools.ietf.org/html/rfc6749#section-1.3.4 for more details.
class const Oauth2ClientCredentials({
  /// The client identifier.
  final pulumi.Input<String?>? clientId,

  /// Secret version reference containing the client secret.
  final pulumi.Input<Secret?>? clientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret':
          ?pulumi.Input.mapOptionalInputValue<Secret, Map<String, dynamic>>(
            clientSecret,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalObjectInput(
        map['clientSecret'],
        Secret.fromMap,
      ),
    );
  }
}
