// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering ActionGatewayProviderCredential resources.
class const ActionGatewayProviderCredentialState({
  /// The key or token sent to the tool provider. For `kind = "apiKey"`, either this or `apiKeyWo` is required; neither is accepted otherwise. Changing it rotates the key in place: the credential keeps its ID, and its connections use the new key on their next call. Stored in state; conflicts with `apiKeyWo`.
  final pulumi.Input<String?>? apiKey,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The key or token sent to the tool provider, as a write-only argument that is never stored in state. Requires Terraform 1.11 or later and `apiKeyWoVersion`.
  final pulumi.Input<String?>? apiKeyWo,

  /// The version of `apiKeyWo`. Changing it rotates the key in place.
  final pulumi.Input<int?>? apiKeyWoVersion,

  /// The HTTPS origin of the tool provider's API, such as `https://api.example.com`. Accepted only by tool providers that allow one. Conflicts with `credentialParameters`. Removing it from the configuration leaves the stored origin in place.
  final pulumi.Input<String?>? baseUrl,

  /// The client ID of your OAuth client. Required for `kind = "oauthClient"` and not accepted otherwise. A credential is bound to the client ID it was registered with, so changing this replaces the credential.
  final pulumi.Input<String?>? clientId,

  /// The client secret of your OAuth client. For `kind = "oauthClient"`, either this or `clientSecretWo` is required; neither is accepted otherwise. Changing it rotates the secret in place. Stored in state; conflicts with `clientSecretWo`.
  final pulumi.Input<String?>? clientSecret,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// The client secret of your OAuth client, as a write-only argument that is never stored in state. Requires Terraform 1.11 or later and `clientSecretWoVersion`.
  final pulumi.Input<String?>? clientSecretWo,

  /// The version of `clientSecretWo`. Changing it rotates the secret in place.
  final pulumi.Input<int?>? clientSecretWoVersion,

  /// When the credential was created.
  final pulumi.Input<String?>? createdAt,

  /// A map of values for the credential parameters the tool provider declares, which the [providers API](https://docs.digitalocean.com/reference/api/) lists as `credentialParameters`. The API validates them and derives `baseUrl` from them. Accepted only for `kind = "apiKey"`. Conflicts with `baseUrl`.
  final pulumi.Input<Map<String, String>?>? credentialParameters,

  /// A label of 1 to 255 characters, unique among your team's credentials for the tool provider, ignoring case.
  final pulumi.Input<String?>? displayName,

  /// The kind of credential: `oauthClient` for an OAuth client you created at the tool provider, or `apiKey` for a key or token. Changing this replaces the credential.
  final pulumi.Input<String?>? kind,

  /// The DigitalOcean user ID of the credential's creator. Empty for a credential shared with the team.
  final pulumi.Input<String?>? owningUserId,

  /// The HTTPS redirect URI registered with your OAuth client, for `kind = "oauthClient"` only. Custom OAuth redirects must be enabled for your account. Omit it to use DigitalOcean's callback. Changing this replaces the credential.
  final pulumi.Input<String?>? redirectUrl,

  /// Whether everyone on your team can see and use the credential instead of only the DigitalOcean user who owns Terraform's API token. Defaults to `false`. Sharing a credential may require the team owner role. Sharing cannot be undone, so changing this from `true` to `false` replaces the credential.
  final pulumi.Input<bool?>? reusableByTeam,

  /// Who can use the credential: `user` for only its creator, or `team`.
  final pulumi.Input<String?>? scope,

  /// The status of the credential: `active` or `disabled`. Connections cannot use a disabled credential.
  final pulumi.Input<String?>? status,

  /// The slug of the tool provider the credential is for, such as `github` or `jira`. The `digitalocean.getActionGatewayProviders` data source lists the available providers and, in `authTypes`, the kinds of credential each accepts. Changing this replaces the credential.
  final pulumi.Input<String?>? toolProvider,

  /// When the credential was last modified.
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiKey': ?apiKey,
      'apiKeyWo': ?apiKeyWo,
      'apiKeyWoVersion': ?apiKeyWoVersion,
      'baseUrl': ?baseUrl,
      'clientId': ?clientId,
      'clientSecret': ?clientSecret,
      'clientSecretWo': ?clientSecretWo,
      'clientSecretWoVersion': ?clientSecretWoVersion,
      'createdAt': ?createdAt,
      'credentialParameters': ?credentialParameters,
      'displayName': ?displayName,
      'kind': ?kind,
      'owningUserId': ?owningUserId,
      'redirectUrl': ?redirectUrl,
      'reusableByTeam': ?reusableByTeam,
      'scope': ?scope,
      'status': ?status,
      'toolProvider': ?toolProvider,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiKey: pulumi.decodeOptionalInput(map['apiKey'], pulumi.decodeString),
      apiKeyWo: pulumi.decodeOptionalInput(
        map['apiKeyWo'],
        pulumi.decodeString,
      ),
      apiKeyWoVersion: pulumi.decodeOptionalInput(
        map['apiKeyWoVersion'],
        pulumi.decodeInt,
      ),
      baseUrl: pulumi.decodeOptionalInput(map['baseUrl'], pulumi.decodeString),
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
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      credentialParameters: pulumi.decodeOptionalInput(
        map['credentialParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      kind: pulumi.decodeOptionalInput(map['kind'], pulumi.decodeString),
      owningUserId: pulumi.decodeOptionalInput(
        map['owningUserId'],
        pulumi.decodeString,
      ),
      redirectUrl: pulumi.decodeOptionalInput(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      reusableByTeam: pulumi.decodeOptionalInput(
        map['reusableByTeam'],
        pulumi.decodeBool,
      ),
      scope: pulumi.decodeOptionalInput(map['scope'], pulumi.decodeString),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      toolProvider: pulumi.decodeOptionalInput(
        map['toolProvider'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
