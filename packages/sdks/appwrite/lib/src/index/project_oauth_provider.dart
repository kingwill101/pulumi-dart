import 'package:pulumi/pulumi.dart' as pulumi;

import 'project_oauth_provider_args.dart';
import 'project_oauth_provider_state.dart';

class ProjectOauthProvider extends pulumi.CustomResource {
  /// The ID of a custom Okta authorization server. Leave unset to use the organization's default. Only for okta.
  late final pulumi.Output<String?> authorizationServerId;

  /// The OpenID Connect authorization endpoint URL. Only for oidc.
  late final pulumi.Output<String?> authorizationUrl;

  /// The OAuth2 application's client ID, under whatever name the provider gives it: app ID, application ID, app key, or for Apple the Services ID.
  late final pulumi.Output<String?> clientId;

  /// The OAuth2 application's client secret, or for Apple the contents of the .p8 key file. Appwrite never returns it, so a change made outside Terraform is not detected. Stored in Terraform state; prefer client_secret_wo, which is not.
  late final pulumi.Output<String?> clientSecret;

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The client secret, as a write-only argument. Read from the configuration during apply and never persisted. Change clientSecretWoVersion to apply a new value. Requires Terraform 1.11 or later.
  late final pulumi.Output<String?> clientSecretWo;

  /// Increment to apply a changed client_secret_wo.
  late final pulumi.Output<int?> clientSecretWoVersion;

  /// The Okta organization domain, for example trial-6400025.okta.com. Required to enable Okta. Only for okta.
  late final pulumi.Output<String?> domain;

  /// Whether users can sign in with the provider. Defaults to true. Enabling some providers makes Appwrite check the client ID and secret with the provider, and the apply fails if they are rejected.
  late final pulumi.Output<bool> enabled;

  /// The provider instance to sign in with: the domain of an Auth0, Authentik or FusionAuth tenant, the Keycloak server's domain, or the URL of a self-hosted GitLab instance. Only for auth0, authentik, fusionauth, gitlab, keycloak.
  late final pulumi.Output<String?> endpoint;

  /// The Sign in with Apple key ID. Only for apple.
  late final pulumi.Output<String?> keyId;

  /// For OIDC, the maximum time in seconds since the user last authenticated with the provider before they must sign in again. Appwrite cannot unset it once set, so removing it from the configuration keeps the last value. Only for oidc.
  late final pulumi.Output<int> maxAge;

  /// Additional client IDs (Google) or app bundle IDs (Apple) accepted as the audience of ID tokens for native sign-in. Only for apple, google.
  late final pulumi.Output<List<String>?> nativeClientIds;

  /// Whether sessions can be created from ID tokens obtained on the device by native Google or Apple sign-in. Independent of enabled, and needs clientId or native_client_ids. Only for apple, google.
  late final pulumi.Output<bool?> nativeEnabled;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The prompt values sent with the authorization request, such as consent, login, selectAccount or none. none must be the only value. Appwrite fills in its default when unset (consent for Google), and removing it from the configuration keeps the last value. Appwrite 2.2 accepts prompt only for google and oidc and ignores it for other providers. Only for auth0, discord, github, google, kakao, microsoft, oidc, okta, salesforce, zoho.
  late final pulumi.Output<List<String>> prompts;

  /// The OAuth2 provider to configure, for example github, google or oidc. The resource documentation lists every provider and the arguments it takes. Changing this forces a new resource to be created.
  late final pulumi.Output<String> providerId;

  /// The Keycloak realm name. Only for keycloak.
  late final pulumi.Output<String?> realmName;

  /// The Apple developer team ID. Only for apple.
  late final pulumi.Output<String?> teamId;

  /// The Microsoft Entra ID tenant to accept accounts from: common, organizations, consumers or a tenant ID. Only for microsoft.
  late final pulumi.Output<String?> tenant;

  /// The OpenID Connect token endpoint URL. Only for oidc.
  late final pulumi.Output<String?> tokenUrl;

  /// The OpenID Connect user info endpoint URL. Only for oidc.
  late final pulumi.Output<String?> userInfoUrl;

  /// The OpenID Connect discovery document URL. Enabling OIDC needs either this or all of authorization_url, tokenUrl and user_info_url. Only for oidc.
  late final pulumi.Output<String?> wellKnownUrl;

  /// Creates a new [ProjectOauthProvider].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [ProjectOauthProvider]. {@macro pulumi_index_project_oauth_provider_project_oauth_provider_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  ProjectOauthProvider(
    String name, {
    ProjectOauthProviderArgs? args,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectOauthProvider:ProjectOauthProvider',
         name,
         pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
         pulumi.CustomResourceOptions(
           version: '2.9.0',
           pluginDownloadURL:
               'github://api.github.com/kingwill101/pulumi-appwrite',
         ).merge(options),
         additionalSecretOutputs: const ['clientSecret', 'clientSecretWo'],
       ) {
    authorizationServerId = registerOutput<String?>('authorizationServerId');
    authorizationUrl = registerOutput<String?>('authorizationUrl');
    clientId = registerOutput<String?>('clientId');
    clientSecret = registerOutput<String?>('clientSecret', isSecret: true);
    clientSecretWo = registerOutput<String?>('clientSecretWo', isSecret: true);
    clientSecretWoVersion = registerOutput<int?>('clientSecretWoVersion');
    domain = registerOutput<String?>('domain');
    enabled = registerOutput<bool>('enabled');
    endpoint = registerOutput<String?>('endpoint');
    keyId = registerOutput<String?>('keyId');
    maxAge = registerOutput<int>('maxAge');
    nativeClientIds = registerOutput<List<String>?>(
      'nativeClientIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    nativeEnabled = registerOutput<bool?>('nativeEnabled');
    projectId = registerOutput<String>('projectId');
    prompts = registerOutput<List<String>>(
      'prompts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    providerId = registerOutput<String>('providerId');
    realmName = registerOutput<String?>('realmName');
    teamId = registerOutput<String?>('teamId');
    tenant = registerOutput<String?>('tenant');
    tokenUrl = registerOutput<String?>('tokenUrl');
    userInfoUrl = registerOutput<String?>('userInfoUrl');
    wellKnownUrl = registerOutput<String?>('wellKnownUrl');
  }

  /// Gets an existing [ProjectOauthProvider] resource's state with the given [name] and [id].
  static ProjectOauthProvider get(
    String name,
    pulumi.Input<String> id, {
    ProjectOauthProviderState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return ProjectOauthProvider._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  ProjectOauthProvider._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/projectOauthProvider:ProjectOauthProvider',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    authorizationServerId = registerOutput<String?>('authorizationServerId');
    authorizationUrl = registerOutput<String?>('authorizationUrl');
    clientId = registerOutput<String?>('clientId');
    clientSecret = registerOutput<String?>('clientSecret', isSecret: true);
    clientSecretWo = registerOutput<String?>('clientSecretWo', isSecret: true);
    clientSecretWoVersion = registerOutput<int?>('clientSecretWoVersion');
    domain = registerOutput<String?>('domain');
    enabled = registerOutput<bool>('enabled');
    endpoint = registerOutput<String?>('endpoint');
    keyId = registerOutput<String?>('keyId');
    maxAge = registerOutput<int>('maxAge');
    nativeClientIds = registerOutput<List<String>?>(
      'nativeClientIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    nativeEnabled = registerOutput<bool?>('nativeEnabled');
    projectId = registerOutput<String>('projectId');
    prompts = registerOutput<List<String>>(
      'prompts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    providerId = registerOutput<String>('providerId');
    realmName = registerOutput<String?>('realmName');
    teamId = registerOutput<String?>('teamId');
    tenant = registerOutput<String?>('tenant');
    tokenUrl = registerOutput<String?>('tokenUrl');
    userInfoUrl = registerOutput<String?>('userInfoUrl');
    wellKnownUrl = registerOutput<String?>('wellKnownUrl');
  }

  /// Creates a typed reference to an existing [ProjectOauthProvider] resource.
  ProjectOauthProvider.reference(String urn)
    : super(
        'appwrite:index/projectOauthProvider:ProjectOauthProvider',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        additionalSecretOutputs: const ['clientSecret', 'clientSecretWo'],
        isResourceReference: true,
      ) {
    authorizationServerId = registerOutput<String?>('authorizationServerId');
    authorizationUrl = registerOutput<String?>('authorizationUrl');
    clientId = registerOutput<String?>('clientId');
    clientSecret = registerOutput<String?>('clientSecret', isSecret: true);
    clientSecretWo = registerOutput<String?>('clientSecretWo', isSecret: true);
    clientSecretWoVersion = registerOutput<int?>('clientSecretWoVersion');
    domain = registerOutput<String?>('domain');
    enabled = registerOutput<bool>('enabled');
    endpoint = registerOutput<String?>('endpoint');
    keyId = registerOutput<String?>('keyId');
    maxAge = registerOutput<int>('maxAge');
    nativeClientIds = registerOutput<List<String>?>(
      'nativeClientIds',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    nativeEnabled = registerOutput<bool?>('nativeEnabled');
    projectId = registerOutput<String>('projectId');
    prompts = registerOutput<List<String>>(
      'prompts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    providerId = registerOutput<String>('providerId');
    realmName = registerOutput<String?>('realmName');
    teamId = registerOutput<String?>('teamId');
    tenant = registerOutput<String?>('tenant');
    tokenUrl = registerOutput<String?>('tokenUrl');
    userInfoUrl = registerOutput<String?>('userInfoUrl');
    wellKnownUrl = registerOutput<String?>('wellKnownUrl');
  }
}
