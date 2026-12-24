// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SpringCloudDevToolPortalSso({
  /// Specifies the public identifier for the application.
  final pulumi.Input<String?>? clientId,

  /// Specifies the secret known only to the application and the authorization server.
  final pulumi.Input<String?>? clientSecret,

  /// Specifies the URI of a JSON file with generic OIDC provider configuration.
  final pulumi.Input<String?>? metadataUrl,

  /// Specifies a list of specific actions applications can be allowed to do on a user's behalf.
  final pulumi.Input<List<String>?>? scopes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'metadataUrl': ?metadataUrl,
      'scopes': ?scopes,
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
      metadataUrl: pulumi.decodeOptionalInput(
        map['metadataUrl'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
