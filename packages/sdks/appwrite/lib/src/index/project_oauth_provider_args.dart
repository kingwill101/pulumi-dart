import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_index_project_oauth_provider_project_oauth_provider_args_doc}
/// The set of arguments for ProjectOauthProvider.
/// {@endtemplate}
/// {@macro pulumi_index_project_oauth_provider_project_oauth_provider_args_doc}
class const ProjectOauthProviderArgs({
  /// The ID of a custom Okta authorization server. Leave unset to use the organization's default. Only for okta.
  final pulumi.Input<String?>? authorizationServerId,

  /// The OpenID Connect authorization endpoint URL. Only for oidc.
  final pulumi.Input<String?>? authorizationUrl,

  /// The OAuth2 application's client ID, under whatever name the provider gives it: app ID, application ID, app key, or for Apple the Services ID.
  final pulumi.Input<String?>? clientId,

  /// The OAuth2 application's client secret, or for Apple the contents of the .p8 key file. Appwrite never returns it, so a change made outside Terraform is not detected. Stored in Terraform state; prefer client_secret_wo, which is not.
  final pulumi.Input<String?>? clientSecret,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The client secret, as a write-only argument. Read from the configuration during apply and never persisted. Change clientSecretWoVersion to apply a new value. Requires Terraform 1.11 or later.
  final pulumi.Input<String?>? clientSecretWo,

  /// Increment to apply a changed client_secret_wo.
  final pulumi.Input<int?>? clientSecretWoVersion,

  /// The Okta organization domain, for example trial-6400025.okta.com. Required to enable Okta. Only for okta.
  final pulumi.Input<String?>? domain,

  /// Whether users can sign in with the provider. Defaults to true. Enabling some providers makes Appwrite check the client ID and secret with the provider, and the apply fails if they are rejected.
  final pulumi.Input<bool?>? enabled,

  /// The provider instance to sign in with: the domain of an Auth0, Authentik or FusionAuth tenant, the Keycloak server's domain, or the URL of a self-hosted GitLab instance. Only for auth0, authentik, fusionauth, gitlab, keycloak.
  final pulumi.Input<String?>? endpoint,

  /// The Sign in with Apple key ID. Only for apple.
  final pulumi.Input<String?>? keyId,

  /// For OIDC, the maximum time in seconds since the user last authenticated with the provider before they must sign in again. Appwrite cannot unset it once set, so removing it from the configuration keeps the last value. Only for oidc.
  final pulumi.Input<int?>? maxAge,

  /// Additional client IDs (Google) or app bundle IDs (Apple) accepted as the audience of ID tokens for native sign-in. Only for apple, google.
  final pulumi.Input<List<String>?>? nativeClientIds,

  /// Whether sessions can be created from ID tokens obtained on the device by native Google or Apple sign-in. Independent of enabled, and needs clientId or native_client_ids. Only for apple, google.
  final pulumi.Input<bool?>? nativeEnabled,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The prompt values sent with the authorization request, such as consent, login, selectAccount or none. none must be the only value. Appwrite fills in its default when unset (consent for Google), and removing it from the configuration keeps the last value. Appwrite 2.2 accepts prompt only for google and oidc and ignores it for other providers. Only for auth0, discord, github, google, kakao, microsoft, oidc, okta, salesforce, zoho.
  final pulumi.Input<List<String>?>? prompts,

  /// The OAuth2 provider to configure, for example github, google or oidc. The resource documentation lists every provider and the arguments it takes. Changing this forces a new resource to be created.
  required final pulumi.Input<String> providerId,

  /// The Keycloak realm name. Only for keycloak.
  final pulumi.Input<String?>? realmName,

  /// The Apple developer team ID. Only for apple.
  final pulumi.Input<String?>? teamId,

  /// The Microsoft Entra ID tenant to accept accounts from: common, organizations, consumers or a tenant ID. Only for microsoft.
  final pulumi.Input<String?>? tenant,

  /// The OpenID Connect token endpoint URL. Only for oidc.
  final pulumi.Input<String?>? tokenUrl,

  /// The OpenID Connect user info endpoint URL. Only for oidc.
  final pulumi.Input<String?>? userInfoUrl,

  /// The OpenID Connect discovery document URL. Enabling OIDC needs either this or all of authorization_url, tokenUrl and user_info_url. Only for oidc.
  final pulumi.Input<String?>? wellKnownUrl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizationServerId': ?authorizationServerId,
      'authorizationUrl': ?authorizationUrl,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'clientSecretWo': ?clientSecretWo,
      'clientSecretWoVersion': ?clientSecretWoVersion,
      'domain': ?domain,
      'enabled': ?enabled,
      'endpoint': ?endpoint,
      'keyId': ?keyId,
      'maxAge': ?maxAge,
      'nativeClientIds': ?nativeClientIds,
      'nativeEnabled': ?nativeEnabled,
      'projectId': ?projectId,
      'prompts': ?prompts,
      'providerId': providerId,
      'realmName': ?realmName,
      'teamId': ?teamId,
      'tenant': ?tenant,
      'tokenUrl': ?tokenUrl,
      'userInfoUrl': ?userInfoUrl,
      'wellKnownUrl': ?wellKnownUrl,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizationServerId: pulumi.decodeOptionalInput(
        map['authorizationServerId'],
        pulumi.decodeString,
      ),
      authorizationUrl: pulumi.decodeOptionalInput(
        map['authorizationUrl'],
        pulumi.decodeString,
      ),
      clientId: pulumi.decodeOptionalInput(
        map['clientId'],
        pulumi.decodeString,
      ),
      clientSecret: pulumi.decodeOptionalInput(
        map['clientSecret'],
        pulumi.decodeString,
      ),
      clientSecretWo: pulumi.decodeOptionalInput(
        map['clientSecretWo'],
        pulumi.decodeString,
      ),
      clientSecretWoVersion: pulumi.decodeOptionalInput(
        map['clientSecretWoVersion'],
        pulumi.decodeInt,
      ),
      domain: pulumi.decodeOptionalInput(map['domain'], pulumi.decodeString),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      keyId: pulumi.decodeOptionalInput(map['keyId'], pulumi.decodeString),
      maxAge: pulumi.decodeOptionalInput(map['maxAge'], pulumi.decodeInt),
      nativeClientIds: pulumi.decodeOptionalInput(
        map['nativeClientIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      nativeEnabled: pulumi.decodeOptionalInput(
        map['nativeEnabled'],
        pulumi.decodeBool,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      prompts: pulumi.decodeOptionalInput(
        map['prompts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      providerId: pulumi.decodeInput(map['providerId'], pulumi.decodeString),
      realmName: pulumi.decodeOptionalInput(
        map['realmName'],
        pulumi.decodeString,
      ),
      teamId: pulumi.decodeOptionalInput(map['teamId'], pulumi.decodeString),
      tenant: pulumi.decodeOptionalInput(map['tenant'], pulumi.decodeString),
      tokenUrl: pulumi.decodeOptionalInput(
        map['tokenUrl'],
        pulumi.decodeString,
      ),
      userInfoUrl: pulumi.decodeOptionalInput(
        map['userInfoUrl'],
        pulumi.decodeString,
      ),
      wellKnownUrl: pulumi.decodeOptionalInput(
        map['wellKnownUrl'],
        pulumi.decodeString,
      ),
    );
  }
}
