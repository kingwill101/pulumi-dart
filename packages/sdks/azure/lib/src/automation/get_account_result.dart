// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_account_identity.dart';
import 'get_account_private_endpoint_connection.dart';

/// Result data returned by getAccount.
class const GetAccountResult({
  /// The Endpoint for this Automation Account.
  final String? endpoint,

  /// The URL of automation hybrid service which is used for hybrid worker on-boarding With this Automation Account.
  final String? hybridServiceUrl,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// (Optional) An `identity` block as defined below.
  final List<GetAccountIdentity>? identities,
  final String? name,

  /// The Primary Access Key for the Automation Account.
  final String? primaryKey,
  final List<GetAccountPrivateEndpointConnection>? privateEndpointConnections,
  final String? resourceGroupName,

  /// The Secondary Access Key for the Automation Account.
  final String? secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'endpoint': ?endpoint,
      'hybridServiceUrl': ?hybridServiceUrl,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetAccountIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'name': ?name,
      'primaryKey': ?primaryKey,
      'privateEndpointConnections': ?switch (privateEndpointConnections) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetAccountPrivateEndpointConnection,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'resourceGroupName': ?resourceGroupName,
      'secondaryKey': ?secondaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      endpoint: pulumi.decodeOptional(map['endpoint'], pulumi.decodeString),
      hybridServiceUrl: pulumi.decodeOptional(
        map['hybridServiceUrl'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetAccountIdentity.fromMap),
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      privateEndpointConnections: pulumi.decodeOptional(
        map['privateEndpointConnections'],
        (value) => pulumi.decodeObjectList(
          value,
          GetAccountPrivateEndpointConnection.fromMap,
        ),
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
    );
  }
}
