import 'package:pulumi/pulumi.dart' as pulumi;

import 'app_args.dart';
import 'app_state.dart';

class App extends pulumi.CustomResource {
  /// The app ID, which is also its OAuth2 client ID. Generated when not set. Changing this forces a new resource to be created.
  late final pulumi.Output<String> appId;

  /// The app's homepage URL, shown to users when they authorize it. Defaults to empty.
  late final pulumi.Output<String> clientUri;

  /// Support or security contact email addresses, up to 100. Defaults to none.
  late final pulumi.Output<List<String>> contacts;

  /// The app creation timestamp in ISO 8601 format.
  late final pulumi.Output<String> createdAt;

  /// The URL where users can ask for their data to be deleted, shown when they authorize the app. Defaults to empty.
  late final pulumi.Output<String> dataDeletionUrl;

  /// The description shown to users when they authorize the app, up to 1024 characters. Defaults to empty.
  late final pulumi.Output<String> description;

  /// Whether the app may use the OAuth2 device authorization grant (RFC 8628), for input-constrained devices such as TVs and command-line tools. Defaults to false.
  late final pulumi.Output<bool> deviceFlow;

  /// Whether the app is enabled. A disabled app cannot be installed. Defaults to true.
  late final pulumi.Output<bool> enabled;

  /// Image URLs, such as screenshots, shown to users when they authorize the app, up to 100. Defaults to none.
  late final pulumi.Output<List<String>> images;

  /// The URL users are sent to after they install the app on a team or update the installation, under the same rules as redirect_uris. Defaults to empty, for no redirect.
  late final pulumi.Output<String> installationRedirectUrl;

  /// The scopes the app asks for when a team installs it, up to 100. Only scopes the project's OAuth2 server allows for installations are accepted. An installation is granted the scopes the app asks for when it is created or updated; changing them here does not change existing installations. Defaults to none.
  late final pulumi.Output<List<String>> installationScopes;

  /// Labels for the app, up to 1000 of up to 36 letters and digits each. Users cannot change them; only an API key can. `official` is refused: Appwrite stops every change to an app that carries it, including its deletion. The `oauth-dcr` label Appwrite puts on apps created by dynamic client registration is left out, since nothing but the server can set or remove it. Defaults to none.
  late final pulumi.Output<List<String>> labels;

  /// The app's logo URL, shown to users when they authorize it. Defaults to empty.
  late final pulumi.Output<String> logoUri;

  /// The app name, up to 128 characters.
  late final pulumi.Output<String> name;

  /// The URIs the OpenID Connect logout endpoint may redirect users to after ending their session, under the same rules as redirect_uris. Defaults to none.
  late final pulumi.Output<List<String>> postLogoutRedirectUris;

  /// The app's privacy policy URL, shown to users when they authorize it. Defaults to empty.
  late final pulumi.Output<String> privacyPolicyUrl;

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  late final pulumi.Output<String> projectId;

  /// The URIs the app may redirect users to after they authorize it. Each must be an https URL, an http loopback URL (localhost, 127.0.0.1 or [::1]), or a private-use scheme URI such as `com.example.app:/oauth`, without a fragment.
  late final pulumi.Output<List<String>> redirectUris;

  /// The app's support URL, shown to users when they authorize it. Defaults to empty.
  late final pulumi.Output<String> supportUrl;

  /// The tagline shown to users when they authorize the app, up to 256 characters. Defaults to empty.
  late final pulumi.Output<String> tagline;

  /// Tags shown to users when they authorize the app, up to 100 of up to 64 characters each. Defaults to none.
  late final pulumi.Output<List<String>> tags;

  /// The ID of the project team that owns the app. Changing it transfers the app to that team in place. Appwrite cannot take an app away from its team, so removing this argument leaves the owner as it is.
  late final pulumi.Output<String> teamId;

  /// The app's terms of service URL, shown to users when they authorize it. Defaults to empty.
  late final pulumi.Output<String> termsUrl;

  /// The OAuth2 client type: `confidential` for a server-side client that authenticates with a client secret, or `public` for a single-page, mobile or native app that cannot keep one and must use PKCE instead. An app with client secrets cannot become `public` until they are deleted, and a `public` app cannot have any. Defaults to `confidential`.
  late final pulumi.Output<String> type;

  /// The app last update timestamp in ISO 8601 format.
  late final pulumi.Output<String> updatedAt;

  /// Creates a new [App].
  /// [name] The Pulumi resource name.
  /// [args] Arguments used to configure this [App]. {@macro pulumi_index_app_app_args_doc}
  /// [options] Resource options controlling this resource's behavior.
  App(String name, {AppArgs? args, pulumi.CustomResourceOptions? options})
    : super(
        'appwrite:index/app:App',
        name,
        pulumi.Input.mapToInputs(args?.toMap() ?? const {}),
        pulumi.CustomResourceOptions(
          version: '2.9.2',
          pluginDownloadURL:
              'github://api.github.com/kingwill101/pulumi-appwrite',
        ).merge(options),
      ) {
    appId = registerOutput<String>('appId');
    clientUri = registerOutput<String>('clientUri');
    contacts = registerOutput<List<String>>(
      'contacts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    createdAt = registerOutput<String>('createdAt');
    dataDeletionUrl = registerOutput<String>('dataDeletionUrl');
    description = registerOutput<String>('description');
    deviceFlow = registerOutput<bool>('deviceFlow');
    enabled = registerOutput<bool>('enabled');
    images = registerOutput<List<String>>(
      'images',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    installationRedirectUrl = registerOutput<String>('installationRedirectUrl');
    installationScopes = registerOutput<List<String>>(
      'installationScopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    labels = registerOutput<List<String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    logoUri = registerOutput<String>('logoUri');
    this.name = registerOutput<String>('name');
    postLogoutRedirectUris = registerOutput<List<String>>(
      'postLogoutRedirectUris',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privacyPolicyUrl = registerOutput<String>('privacyPolicyUrl');
    projectId = registerOutput<String>('projectId');
    redirectUris = registerOutput<List<String>>(
      'redirectUris',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    supportUrl = registerOutput<String>('supportUrl');
    tagline = registerOutput<String>('tagline');
    tags = registerOutput<List<String>>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    teamId = registerOutput<String>('teamId');
    termsUrl = registerOutput<String>('termsUrl');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Gets an existing [App] resource's state with the given [name] and [id].
  static App get(
    String name,
    pulumi.Input<String> id, {
    AppState? state,
    pulumi.CustomResourceOptions? options,
  }) {
    return App._get(
      name,
      state: state?.toMap(),
      options: pulumi.CustomResourceOptions(id: id).merge(options),
    );
  }

  App._get(
    String name, {
    Map<String, dynamic>? state,
    pulumi.CustomResourceOptions? options,
  }) : super(
         'appwrite:index/app:App',
         name,
         pulumi.Input.mapToInputs(state ?? const <String, dynamic>{}),
         options ?? pulumi.CustomResourceOptions(),
       ) {
    appId = registerOutput<String>('appId');
    clientUri = registerOutput<String>('clientUri');
    contacts = registerOutput<List<String>>(
      'contacts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    createdAt = registerOutput<String>('createdAt');
    dataDeletionUrl = registerOutput<String>('dataDeletionUrl');
    description = registerOutput<String>('description');
    deviceFlow = registerOutput<bool>('deviceFlow');
    enabled = registerOutput<bool>('enabled');
    images = registerOutput<List<String>>(
      'images',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    installationRedirectUrl = registerOutput<String>('installationRedirectUrl');
    installationScopes = registerOutput<List<String>>(
      'installationScopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    labels = registerOutput<List<String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    logoUri = registerOutput<String>('logoUri');
    this.name = registerOutput<String>('name');
    postLogoutRedirectUris = registerOutput<List<String>>(
      'postLogoutRedirectUris',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privacyPolicyUrl = registerOutput<String>('privacyPolicyUrl');
    projectId = registerOutput<String>('projectId');
    redirectUris = registerOutput<List<String>>(
      'redirectUris',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    supportUrl = registerOutput<String>('supportUrl');
    tagline = registerOutput<String>('tagline');
    tags = registerOutput<List<String>>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    teamId = registerOutput<String>('teamId');
    termsUrl = registerOutput<String>('termsUrl');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }

  /// Creates a typed reference to an existing [App] resource.
  App.reference(String urn)
    : super(
        'appwrite:index/app:App',
        pulumi.parseUrn(urn).urnName,
        const <String, pulumi.Input<dynamic>>{},
        pulumi.CustomResourceOptions(urn: pulumi.input(urn)),
        isResourceReference: true,
      ) {
    appId = registerOutput<String>('appId');
    clientUri = registerOutput<String>('clientUri');
    contacts = registerOutput<List<String>>(
      'contacts',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    createdAt = registerOutput<String>('createdAt');
    dataDeletionUrl = registerOutput<String>('dataDeletionUrl');
    description = registerOutput<String>('description');
    deviceFlow = registerOutput<bool>('deviceFlow');
    enabled = registerOutput<bool>('enabled');
    images = registerOutput<List<String>>(
      'images',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    installationRedirectUrl = registerOutput<String>('installationRedirectUrl');
    installationScopes = registerOutput<List<String>>(
      'installationScopes',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    labels = registerOutput<List<String>>(
      'labels',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    logoUri = registerOutput<String>('logoUri');
    name = registerOutput<String>('name');
    postLogoutRedirectUris = registerOutput<List<String>>(
      'postLogoutRedirectUris',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    privacyPolicyUrl = registerOutput<String>('privacyPolicyUrl');
    projectId = registerOutput<String>('projectId');
    redirectUris = registerOutput<List<String>>(
      'redirectUris',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    supportUrl = registerOutput<String>('supportUrl');
    tagline = registerOutput<String>('tagline');
    tags = registerOutput<List<String>>(
      'tags',
      decoder: (raw) => pulumi.decodeOptional(
        raw,
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
    teamId = registerOutput<String>('teamId');
    termsUrl = registerOutput<String>('termsUrl');
    type = registerOutput<String>('type');
    updatedAt = registerOutput<String>('updatedAt');
  }
}
