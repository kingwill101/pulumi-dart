// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_action_gateway_connection_authorization.dart';
import 'get_action_gateway_connection_vpc.dart';

/// Result data returned by getActionGatewayConnection.
class const GetActionGatewayConnectionResult({
  /// The authorization the account holder still has to complete. Set only while the connection is pending.
  final List<GetActionGatewayConnectionAuthorization>? authorizations,

  /// The provider's connection parameters.
  final Map<String, String>? connectionParameters,

  /// When the connection was created.
  final String? createdAt,

  /// The ID of the team provider credential the connection uses, empty for `digitaloceanOauth`.
  final String? credentialId,

  /// The kind of credential the connection uses: `digitaloceanOauth`, `privateOauth`, or `teamApiKey`.
  final String? credentialKind,

  /// When the account holder completed authorization.
  final String? grantedAt,

  /// The ID of the connection.
  final String? id,

  /// The DigitalOcean user ID of the user who created the connection.
  final String? owningUserId,

  /// The OAuth scopes granted, or requested while pending.
  final List<String>? scopes,

  /// The status of the authorization.
  final String? status,

  /// The slug of the tool provider.
  final String? toolProvider,

  /// The human-readable name of the tool provider.
  final String? toolProviderDisplayName,

  /// When the connection was last modified.
  final String? updatedAt,

  /// The actor ID the connection acts for.
  final String? userId,

  /// The private network the connection's calls use, when configured.
  final List<GetActionGatewayConnectionVpc>? vpcs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authorizations': ?switch (authorizations) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGatewayConnectionAuthorization,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'connectionParameters': ?connectionParameters,
      'createdAt': ?createdAt,
      'credentialId': ?credentialId,
      'credentialKind': ?credentialKind,
      'grantedAt': ?grantedAt,
      'id': ?id,
      'owningUserId': ?owningUserId,
      'scopes': ?scopes,
      'status': ?status,
      'toolProvider': ?toolProvider,
      'toolProviderDisplayName': ?toolProviderDisplayName,
      'updatedAt': ?updatedAt,
      'userId': ?userId,
      'vpcs': ?switch (vpcs) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetActionGatewayConnectionVpc,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authorizations: pulumi.decodeOptional(
        map['authorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayConnectionAuthorization.fromMap,
        ),
      ),
      connectionParameters: pulumi.decodeOptional(
        map['connectionParameters'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      credentialId: pulumi.decodeOptional(
        map['credentialId'],
        pulumi.decodeString,
      ),
      credentialKind: pulumi.decodeOptional(
        map['credentialKind'],
        pulumi.decodeString,
      ),
      grantedAt: pulumi.decodeOptional(map['grantedAt'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      owningUserId: pulumi.decodeOptional(
        map['owningUserId'],
        pulumi.decodeString,
      ),
      scopes: pulumi.decodeOptional(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeOptional(map['status'], pulumi.decodeString),
      toolProvider: pulumi.decodeOptional(
        map['toolProvider'],
        pulumi.decodeString,
      ),
      toolProviderDisplayName: pulumi.decodeOptional(
        map['toolProviderDisplayName'],
        pulumi.decodeString,
      ),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
      userId: pulumi.decodeOptional(map['userId'], pulumi.decodeString),
      vpcs: pulumi.decodeOptional(
        map['vpcs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetActionGatewayConnectionVpc.fromMap,
        ),
      ),
    );
  }
}
