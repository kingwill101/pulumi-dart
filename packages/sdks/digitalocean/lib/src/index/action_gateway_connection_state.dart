// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'action_gateway_connection_authorization.dart';
import 'action_gateway_connection_vpc.dart';

/// Input properties used for looking up and filtering ActionGatewayConnection resources.
class const ActionGatewayConnectionState({
  /// The authorization the account holder still has to complete. Set only while the connection is pending.
  final pulumi.Input<List<ActionGatewayConnectionAuthorization>?>?
  authorizations,

  /// A map of values for the provider's connection parameters, such as `siteUrl` for Jira.
  final pulumi.Input<Map<String, String>?>? connectionParameters,

  /// When the connection was created.
  final pulumi.Input<String?>? createdAt,

  /// The ID of a `digitalocean.ActionGatewayProviderCredential`, such as your own OAuth application or an API key, to connect through. When omitted, DigitalOcean's shared OAuth application is used.
  final pulumi.Input<String?>? credentialId,

  /// The kind of credential the connection uses: `digitaloceanOauth`, `privateOauth`, or `teamApiKey`.
  final pulumi.Input<String?>? credentialKind,

  /// When the account holder completed authorization.
  final pulumi.Input<String?>? grantedAt,

  /// The DigitalOcean user ID of the user who created the connection.
  final pulumi.Input<String?>? owningUserId,

  /// The OAuth scopes to request. When omitted or empty, every scope the provider offers is requested. Ignored for API-key credentials.
  final pulumi.Input<List<String>?>? scopes,

  /// The status of the authorization.
  final pulumi.Input<String?>? status,

  /// The slug of the tool provider, such as `github` or `jira`. The `digitalocean.getActionGatewayProviders` data source lists the available providers.
  final pulumi.Input<String?>? toolProvider,

  /// The human-readable name of the tool provider.
  final pulumi.Input<String?>? toolProviderDisplayName,

  /// When the connection was last modified.
  final pulumi.Input<String?>? updatedAt,

  /// The actor ID the connection acts for: 1 to 64 characters from `[A-Za-z0-9._-]`. Use the actor ID of the sessions that need this account.
  final pulumi.Input<String?>? userId,

  /// Routes the connection's calls through a VPC. VPC networking must be enabled for your team.
  final pulumi.Input<ActionGatewayConnectionVpc?>? vpc,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ActionGatewayConnectionAuthorization>,
            List<Map<String, dynamic>>
          >(
            authorizations,
            (value) =>
                pulumi.Input.encodeList<
                  ActionGatewayConnectionAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'connectionParameters': ?connectionParameters,
      'createdAt': ?createdAt,
      'credentialId': ?credentialId,
      'credentialKind': ?credentialKind,
      'grantedAt': ?grantedAt,
      'owningUserId': ?owningUserId,
      'scopes': ?scopes,
      'status': ?status,
      'toolProvider': ?toolProvider,
      'toolProviderDisplayName': ?toolProviderDisplayName,
      'updatedAt': ?updatedAt,
      'userId': ?userId,
      'vpc':
          ?pulumi.Input.mapOptionalInputValue<
            ActionGatewayConnectionVpc,
            Map<String, dynamic>
          >(vpc, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizations: pulumi.decodeOptionalInput(
        map['authorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          ActionGatewayConnectionAuthorization.fromMap,
        ),
      ),
      connectionParameters: pulumi.decodeOptionalInput(
        map['connectionParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      credentialId: pulumi.decodeOptionalInput(
        map['credentialId'],
        pulumi.decodeString,
      ),
      credentialKind: pulumi.decodeOptionalInput(
        map['credentialKind'],
        pulumi.decodeString,
      ),
      grantedAt: pulumi.decodeOptionalInput(
        map['grantedAt'],
        pulumi.decodeString,
      ),
      owningUserId: pulumi.decodeOptionalInput(
        map['owningUserId'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      toolProvider: pulumi.decodeOptionalInput(
        map['toolProvider'],
        pulumi.decodeString,
      ),
      toolProviderDisplayName: pulumi.decodeOptionalInput(
        map['toolProviderDisplayName'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
      userId: pulumi.decodeOptionalInput(map['userId'], pulumi.decodeString),
      vpc: pulumi.decodeOptionalObjectInput(
        map['vpc'],
        ActionGatewayConnectionVpc.fromMap,
      ),
    );
  }
}
