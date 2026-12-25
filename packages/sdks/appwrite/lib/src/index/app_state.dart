import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering App resources.
class const AppState({
  /// The app ID, which is also its OAuth2 client ID. Generated when not set. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? appId,

  /// The app's homepage URL, shown to users when they authorize it. Defaults to empty.
  final pulumi.Input<String?>? clientUri,

  /// Support or security contact email addresses, up to 100. Defaults to none.
  final pulumi.Input<List<String>?>? contacts,

  /// The app creation timestamp in ISO 8601 format.
  final pulumi.Input<String?>? createdAt,

  /// The URL where users can ask for their data to be deleted, shown when they authorize the app. Defaults to empty.
  final pulumi.Input<String?>? dataDeletionUrl,

  /// The description shown to users when they authorize the app, up to 1024 characters. Defaults to empty.
  final pulumi.Input<String?>? description,

  /// Whether the app may use the OAuth2 device authorization grant (RFC 8628), for input-constrained devices such as TVs and command-line tools. Defaults to false.
  final pulumi.Input<bool?>? deviceFlow,

  /// Whether the app is enabled. A disabled app cannot be installed. Defaults to true.
  final pulumi.Input<bool?>? enabled,

  /// Image URLs, such as screenshots, shown to users when they authorize the app, up to 100. Defaults to none.
  final pulumi.Input<List<String>?>? images,

  /// The URL users are sent to after they install the app on a team or update the installation, under the same rules as redirect_uris. Defaults to empty, for no redirect.
  final pulumi.Input<String?>? installationRedirectUrl,

  /// The scopes the app asks for when a team installs it, up to 100. Only scopes the project's OAuth2 server allows for installations are accepted. An installation is granted the scopes the app asks for when it is created or updated; changing them here does not change existing installations. Defaults to none.
  final pulumi.Input<List<String>?>? installationScopes,

  /// Labels for the app, up to 1000 of up to 36 letters and digits each. Users cannot change them; only an API key can. `official` is refused: Appwrite stops every change to an app that carries it, including its deletion. The `oauth-dcr` label Appwrite puts on apps created by dynamic client registration is left out, since nothing but the server can set or remove it. Defaults to none.
  final pulumi.Input<List<String>?>? labels,

  /// The app's logo URL, shown to users when they authorize it. Defaults to empty.
  final pulumi.Input<String?>? logoUri,

  /// The app name, up to 128 characters.
  final pulumi.Input<String?>? name,

  /// The URIs the OpenID Connect logout endpoint may redirect users to after ending their session, under the same rules as redirect_uris. Defaults to none.
  final pulumi.Input<List<String>?>? postLogoutRedirectUris,

  /// The app's privacy policy URL, shown to users when they authorize it. Defaults to empty.
  final pulumi.Input<String?>? privacyPolicyUrl,

  /// The Appwrite project ID. Defaults to the provider-level project_id. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? projectId,

  /// The URIs the app may redirect users to after they authorize it. Each must be an https URL, an http loopback URL (localhost, 127.0.0.1 or [::1]), or a private-use scheme URI such as `com.example.app:/oauth`, without a fragment.
  final pulumi.Input<List<String>?>? redirectUris,

  /// The app's support URL, shown to users when they authorize it. Defaults to empty.
  final pulumi.Input<String?>? supportUrl,

  /// The tagline shown to users when they authorize the app, up to 256 characters. Defaults to empty.
  final pulumi.Input<String?>? tagline,

  /// Tags shown to users when they authorize the app, up to 100 of up to 64 characters each. Defaults to none.
  final pulumi.Input<List<String>?>? tags,

  /// The ID of the project team that owns the app. Changing it transfers the app to that team in place. Appwrite cannot take an app away from its team, so removing this argument leaves the owner as it is.
  final pulumi.Input<String?>? teamId,

  /// The app's terms of service URL, shown to users when they authorize it. Defaults to empty.
  final pulumi.Input<String?>? termsUrl,

  /// The OAuth2 client type: `confidential` for a server-side client that authenticates with a client secret, or `public` for a single-page, mobile or native app that cannot keep one and must use PKCE instead. An app with client secrets cannot become `public` until they are deleted, and a `public` app cannot have any. Defaults to `confidential`.
  final pulumi.Input<String?>? type,

  /// The app last update timestamp in ISO 8601 format.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'clientUri': ?clientUri,
      'contacts': ?contacts,
      'createdAt': ?createdAt,
      'dataDeletionUrl': ?dataDeletionUrl,
      'description': ?description,
      'deviceFlow': ?deviceFlow,
      'enabled': ?enabled,
      'images': ?images,
      'installationRedirectUrl': ?installationRedirectUrl,
      'installationScopes': ?installationScopes,
      'labels': ?labels,
      'logoUri': ?logoUri,
      'name': ?name,
      'postLogoutRedirectUris': ?postLogoutRedirectUris,
      'privacyPolicyUrl': ?privacyPolicyUrl,
      'projectId': ?projectId,
      'redirectUris': ?redirectUris,
      'supportUrl': ?supportUrl,
      'tagline': ?tagline,
      'tags': ?tags,
      'teamId': ?teamId,
      'termsUrl': ?termsUrl,
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptionalInput(map['appId'], pulumi.decodeString),
      clientUri: pulumi.decodeOptionalInput(
        map['clientUri'],
        pulumi.decodeString,
      ),
      contacts: pulumi.decodeOptionalInput(
        map['contacts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      dataDeletionUrl: pulumi.decodeOptionalInput(
        map['dataDeletionUrl'],
        pulumi.decodeString,
      ),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      deviceFlow: pulumi.decodeOptionalInput(
        map['deviceFlow'],
        pulumi.decodeBool,
      ),
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      images: pulumi.decodeOptionalInput(
        map['images'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      installationRedirectUrl: pulumi.decodeOptionalInput(
        map['installationRedirectUrl'],
        pulumi.decodeString,
      ),
      installationScopes: pulumi.decodeOptionalInput(
        map['installationScopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      logoUri: pulumi.decodeOptionalInput(map['logoUri'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      postLogoutRedirectUris: pulumi.decodeOptionalInput(
        map['postLogoutRedirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      privacyPolicyUrl: pulumi.decodeOptionalInput(
        map['privacyPolicyUrl'],
        pulumi.decodeString,
      ),
      projectId: pulumi.decodeOptionalInput(
        map['projectId'],
        pulumi.decodeString,
      ),
      redirectUris: pulumi.decodeOptionalInput(
        map['redirectUris'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      supportUrl: pulumi.decodeOptionalInput(
        map['supportUrl'],
        pulumi.decodeString,
      ),
      tagline: pulumi.decodeOptionalInput(map['tagline'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      teamId: pulumi.decodeOptionalInput(map['teamId'], pulumi.decodeString),
      termsUrl: pulumi.decodeOptionalInput(
        map['termsUrl'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
