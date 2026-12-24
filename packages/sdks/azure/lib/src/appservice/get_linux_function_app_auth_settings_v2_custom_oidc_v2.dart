// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetLinuxFunctionAppAuthSettingsV2CustomOidcV2({
  /// The endpoint to make the Authorisation Request as supplied by `openidConfigurationEndpoint` response.
  required final pulumi.Input<String> authorisationEndpoint,

  /// The endpoint that provides the keys necessary to validate the token as supplied by `openidConfigurationEndpoint` response.
  required final pulumi.Input<String> certificationUri,

  /// The Client Credential Method used.
  required final pulumi.Input<String> clientCredentialMethod,

  /// The OAuth 2.0 client ID that was created for the app used for authentication.
  required final pulumi.Input<String> clientId,

  /// The app setting name containing the OAuth 2.0 client secret that was created for the app used for authentication.
  required final pulumi.Input<String> clientSecretSettingName,

  /// The endpoint that issued the Token as supplied by `openidConfigurationEndpoint` response.
  required final pulumi.Input<String> issuerEndpoint,

  /// The name which should be used for this Linux Function App.
  required final pulumi.Input<String> name,

  /// The name of the claim that contains the users name.
  required final pulumi.Input<String> nameClaimType,

  /// The endpoint used for OpenID Connect Discovery. For example `https://example.com/.well-known/openid-configuration`.
  required final pulumi.Input<String> openidConfigurationEndpoint,

  /// The list of the scopes that are requested while authenticating.
  required final pulumi.Input<List<String>> scopes,

  /// The endpoint used to request a Token as supplied by `openidConfigurationEndpoint` response.
  required final pulumi.Input<String> tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorisationEndpoint': authorisationEndpoint,
      'certificationUri': certificationUri,
      'clientCredentialMethod': clientCredentialMethod,
      'clientId': clientId,
      'clientSecretSettingName': clientSecretSettingName,
      'issuerEndpoint': issuerEndpoint,
      'name': name,
      'nameClaimType': nameClaimType,
      'openidConfigurationEndpoint': openidConfigurationEndpoint,
      'scopes': scopes,
      'tokenEndpoint': tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorisationEndpoint: pulumi.decodeInput(
        map['authorisationEndpoint'],
        pulumi.decodeString,
      ),
      certificationUri: pulumi.decodeInput(
        map['certificationUri'],
        pulumi.decodeString,
      ),
      clientCredentialMethod: pulumi.decodeInput(
        map['clientCredentialMethod'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecretSettingName: pulumi.decodeInput(
        map['clientSecretSettingName'],
        pulumi.decodeString,
      ),
      issuerEndpoint: pulumi.decodeInput(
        map['issuerEndpoint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nameClaimType: pulumi.decodeInput(
        map['nameClaimType'],
        pulumi.decodeString,
      ),
      openidConfigurationEndpoint: pulumi.decodeInput(
        map['openidConfigurationEndpoint'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenEndpoint: pulumi.decodeInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
