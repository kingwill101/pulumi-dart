// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getDpsSharedAccessPolicy.
class const GetDpsSharedAccessPolicyResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? iothubDpsName,
  final String? name,

  /// The primary connection string of the Shared Access Policy.
  final String? primaryConnectionString,

  /// The primary key used to create the authentication token.
  final String? primaryKey,
  final String? resourceGroupName,

  /// The secondary connection string of the Shared Access Policy.
  final String? secondaryConnectionString,

  /// The secondary key used to create the authentication token.
  final String? secondaryKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'iothubDpsName': ?iothubDpsName,
      'name': ?name,
      'primaryConnectionString': ?primaryConnectionString,
      'primaryKey': ?primaryKey,
      'resourceGroupName': ?resourceGroupName,
      'secondaryConnectionString': ?secondaryConnectionString,
      'secondaryKey': ?secondaryKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      iothubDpsName: pulumi.decodeOptional(
        map['iothubDpsName'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryConnectionString: pulumi.decodeOptional(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      primaryKey: pulumi.decodeOptional(map['primaryKey'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptional(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      secondaryKey: pulumi.decodeOptional(
        map['secondaryKey'],
        pulumi.decodeString,
      ),
    );
  }
}
