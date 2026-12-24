// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ConnectionProfileSalesforceProfileOauth2ClientCredentials({
  /// Client ID to use for authentication.
  final pulumi.Input<String?>? clientId,

  /// Client secret to use for authentication.
  final pulumi.Input<String?>? clientSecret,

  /// A reference to a Secret Manager resource name storing the client secret.
  final pulumi.Input<String?>? secretManagerStoredClientSecret,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'secretManagerStoredClientSecret': ?secretManagerStoredClientSecret,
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
      secretManagerStoredClientSecret: pulumi.decodeOptionalInput(
        map['secretManagerStoredClientSecret'],
        pulumi.decodeString,
      ),
    );
  }
}
