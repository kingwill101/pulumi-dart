// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getActionGatewayProviderCredential.
class const GetActionGatewayProviderCredentialResult({
  /// The HTTPS origin of the tool provider's API, when one is configured.
  final String? baseUrl,

  /// When the credential was created.
  final String? createdAt,

  /// The label of the credential.
  final String? displayName,

  /// The ID of the provider credential.
  final String? id,

  /// The kind of credential, such as `oauthClient` or `apiKey`.
  final String? kind,

  /// The DigitalOcean user ID of the credential's creator. Empty for a credential shared with the team.
  final String? owningUserId,

  /// The redirect URI registered with an OAuth client. Empty when DigitalOcean's callback is used.
  final String? redirectUrl,

  /// Whether everyone on the team can see and use the credential.
  final bool? reusableByTeam,

  /// Who can use the credential: `user` for only its creator, or `team`.
  final String? scope,

  /// The status of the credential: `active` or `disabled`.
  final String? status,

  /// The slug of the tool provider.
  final String? toolProvider,

  /// When the credential was last modified.
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'baseUrl': ?baseUrl,
      'createdAt': ?createdAt,
      'displayName': ?displayName,
      'id': ?id,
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
      baseUrl: pulumi.decodeOptional(map['baseUrl'], pulumi.decodeString),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      displayName: pulumi.decodeOptional(
        map['displayName'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      kind: pulumi.decodeOptional(map['kind'], pulumi.decodeString),
      owningUserId: pulumi.decodeOptional(
        map['owningUserId'],
        pulumi.decodeString,
      ),
      redirectUrl: pulumi.decodeOptional(
        map['redirectUrl'],
        pulumi.decodeString,
      ),
      reusableByTeam: pulumi.decodeOptional(
        map['reusableByTeam'],
        pulumi.decodeBool,
      ),
      scope: pulumi.decodeOptional(map['scope'], pulumi.decodeString),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      toolProvider: pulumi.decodeOptional(
        map['toolProvider'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
