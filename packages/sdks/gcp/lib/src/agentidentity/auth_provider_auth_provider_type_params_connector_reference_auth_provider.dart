// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AuthProviderAuthProviderTypeParamsConnectorReferenceAuthProvider({
  /// Optional. Rich Authorization Requests (RFC 9396) detailing targeted OAuth
  /// resources/scopes, formatted as a JSON array of JSON objects.
  final pulumi.Input<String?>? authorizationDetails,

  /// Required. The name of the referenced connector. For Gemini Enterprise, this
  /// is either a Data Connector name
  /// (`projects/{{project}}/locations/{{location}}/collections/{{collection}}/dataConnector`),
  /// an Authorization name
  /// (`projects/{{project}}/locations/{{location}}/authorizations/{{authorization}}`),
  /// or a connector ID (e.g. `salesforce-connector-prod`).
  required final pulumi.Input<String> connector,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationDetails': ?authorizationDetails,
      'connector': connector,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationDetails: pulumi.decodeOptionalInput(
        map['authorizationDetails'],
        pulumi.decodeString,
      ),
      connector: pulumi.decodeInput(map['connector'], pulumi.decodeString),
    );
  }
}
