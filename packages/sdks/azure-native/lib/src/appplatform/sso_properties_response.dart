// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Single sign-on related configuration
class const SsoPropertiesResponse({
  /// The public identifier for the application
  final pulumi.Input<String?>? clientId,

  /// The secret known only to the application and the authorization server
  final pulumi.Input<String?>? clientSecret,

  /// The URI of Issuer Identifier
  final pulumi.Input<String?>? issuerUri,

  /// It defines the specific actions applications can be allowed to do on a user's behalf
  final pulumi.Input<List<String>?>? scope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'issuerUri': ?issuerUri,
      'scope': ?scope,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      issuerUri: pulumi.decodeOptionalInput(
        map['issuerUri'],
        pulumi.decodeString,
      ),
      scope: pulumi.decodeOptionalInput(
        map['scope'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
