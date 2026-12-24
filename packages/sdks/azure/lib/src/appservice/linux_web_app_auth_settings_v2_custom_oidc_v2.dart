// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const LinuxWebAppAuthSettingsV2CustomOidcV2({
  /// The endpoint to make the Authorisation Request as supplied by `openidConfigurationEndpoint` response.
  final pulumi.Input<String?>? authorisationEndpoint,

  /// The endpoint that provides the keys necessary to validate the token as supplied by `openidConfigurationEndpoint` response.
  final pulumi.Input<String?>? certificationUri,

  /// The Client Credential Method used.
  final pulumi.Input<String?>? clientCredentialMethod,

  /// The ID of the Client to use to authenticate with the Custom OIDC.
  required final pulumi.Input<String> clientId,

  /// The App Setting name that contains the secret for this Custom OIDC Client. This is generated from `name` above and suffixed with `_PROVIDER_AUTHENTICATION_SECRET`.
  final pulumi.Input<String?>? clientSecretSettingName,

  /// The endpoint that issued the Token as supplied by `openidConfigurationEndpoint` response.
  final pulumi.Input<String?>? issuerEndpoint,

  /// The name of the Custom OIDC Authentication Provider.
  ///
  /// &gt; **Note:** An `appSetting` matching this value in upper case with the suffix of `_PROVIDER_AUTHENTICATION_SECRET` is required. e.g. `MYOIDC_PROVIDER_AUTHENTICATION_SECRET` for a value of `myoidc`.
  required final pulumi.Input<String> name,

  /// The name of the claim that contains the users name.
  final pulumi.Input<String?>? nameClaimType,

  /// Specifies the endpoint used for OpenID Connect Discovery. For example `https://example.com/.well-known/openid-configuration`.
  required final pulumi.Input<String> openidConfigurationEndpoint,

  /// The list of the scopes that should be requested while authenticating.
  final pulumi.Input<List<String>?>? scopes,

  /// The endpoint used to request a Token as supplied by `openidConfigurationEndpoint` response.
  final pulumi.Input<String?>? tokenEndpoint,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorisationEndpoint': ?authorisationEndpoint,
      'certificationUri': ?certificationUri,
      'clientCredentialMethod': ?clientCredentialMethod,
      'clientId': clientId,
      'clientSecretSettingName': ?clientSecretSettingName,
      'issuerEndpoint': ?issuerEndpoint,
      'name': name,
      'nameClaimType': ?nameClaimType,
      'openidConfigurationEndpoint': openidConfigurationEndpoint,
      'scopes': ?scopes,
      'tokenEndpoint': ?tokenEndpoint,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorisationEndpoint: pulumi.decodeOptionalInput(
        map['authorisationEndpoint'],
        pulumi.decodeString,
      ),
      certificationUri: pulumi.decodeOptionalInput(
        map['certificationUri'],
        pulumi.decodeString,
      ),
      clientCredentialMethod: pulumi.decodeOptionalInput(
        map['clientCredentialMethod'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeInput(map['clientId'], pulumi.decodeString),
      clientSecretSettingName: pulumi.decodeOptionalInput(
        map['clientSecretSettingName'],
        pulumi.decodeString,
      ),
      issuerEndpoint: pulumi.decodeOptionalInput(
        map['issuerEndpoint'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      nameClaimType: pulumi.decodeOptionalInput(
        map['nameClaimType'],
        pulumi.decodeString,
      ),
      openidConfigurationEndpoint: pulumi.decodeInput(
        map['openidConfigurationEndpoint'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tokenEndpoint: pulumi.decodeOptionalInput(
        map['tokenEndpoint'],
        pulumi.decodeString,
      ),
    );
  }
}
