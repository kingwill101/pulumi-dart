// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_server_identity.dart';

/// Result data returned by getServer.
class const GetServerResult({
  /// The administrator username of the PostgreSQL Server.
  final String? administratorLogin,

  /// The fully qualified domain name of the PostgreSQL Server.
  final String? fqdn,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// An `identity` block as defined below.
  final List<GetServerIdentity>? identities,

  /// The location of the Resource Group in which the PostgreSQL Server exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The SKU name of the PostgreSQL Server.
  final String? skuName,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The version of the PostgreSQL Server.
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'administratorLogin': ?administratorLogin,
      'fqdn': ?fqdn,
      'id': ?id,
      'identities': ?switch (identities) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GetServerIdentity, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'skuName': ?skuName,
      'tags': ?tags,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      administratorLogin: pulumi.decodeOptional(
        map['administratorLogin'],
        pulumi.decodeString,
      ),
      fqdn: pulumi.decodeOptional(map['fqdn'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      identities: pulumi.decodeOptional(
        map['identities'],
        (value) => pulumi.decodeObjectList(value, GetServerIdentity.fromMap),
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      skuName: pulumi.decodeOptional(map['skuName'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
