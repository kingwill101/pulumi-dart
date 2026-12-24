// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getService.
class const GetServiceResult({
  final bool? aadAuthEnabled,
  final int? capacity,
  final String? externalIp,

  /// The FQDN of the Web Pubsub service.
  final String? hostname,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final bool? localAuthEnabled,

  /// The Azure location where the Web Pubsub service exists.
  final String? location,
  final String? name,

  /// The primary access key of the Web Pubsub service.
  final String? primaryAccessKey,

  /// The primary connection string of the Web Pubsub service.
  final String? primaryConnectionString,
  final bool? publicNetworkAccessEnabled,

  /// The publicly accessible port of the Web Pubsub service which is designed for browser/client use.
  final int? publicPort,
  final String? resourceGroupName,

  /// The secondary access key of the Web Pubsub service.
  final String? secondaryAccessKey,

  /// The secondary connection string of the Web Pubsub service.
  final String? secondaryConnectionString,

  /// The publicly accessible port of the Web Pubsub service which is designed for customer server side use.
  final int? serverPort,
  final String? sku,
  final Map<String, String>? tags,
  final bool? tlsClientCertEnabled,
  final String? version,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuthEnabled': ?aadAuthEnabled,
      'capacity': ?capacity,
      'externalIp': ?externalIp,
      'hostname': ?hostname,
      'id': ?id,
      'localAuthEnabled': ?localAuthEnabled,
      'location': ?location,
      'name': ?name,
      'primaryAccessKey': ?primaryAccessKey,
      'primaryConnectionString': ?primaryConnectionString,
      'publicNetworkAccessEnabled': ?publicNetworkAccessEnabled,
      'publicPort': ?publicPort,
      'resourceGroupName': ?resourceGroupName,
      'secondaryAccessKey': ?secondaryAccessKey,
      'secondaryConnectionString': ?secondaryConnectionString,
      'serverPort': ?serverPort,
      'sku': ?sku,
      'tags': ?tags,
      'tlsClientCertEnabled': ?tlsClientCertEnabled,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuthEnabled: pulumi.decodeOptional(
        map['aadAuthEnabled'],
        pulumi.decodeBool,
      ),
      capacity: pulumi.decodeOptional(map['capacity'], pulumi.decodeInt),
      externalIp: pulumi.decodeOptional(map['externalIp'], pulumi.decodeString),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      localAuthEnabled: pulumi.decodeOptional(
        map['localAuthEnabled'],
        pulumi.decodeBool,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primaryAccessKey: pulumi.decodeOptional(
        map['primaryAccessKey'],
        pulumi.decodeString,
      ),
      primaryConnectionString: pulumi.decodeOptional(
        map['primaryConnectionString'],
        pulumi.decodeString,
      ),
      publicNetworkAccessEnabled: pulumi.decodeOptional(
        map['publicNetworkAccessEnabled'],
        pulumi.decodeBool,
      ),
      publicPort: pulumi.decodeOptional(map['publicPort'], pulumi.decodeInt),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      secondaryAccessKey: pulumi.decodeOptional(
        map['secondaryAccessKey'],
        pulumi.decodeString,
      ),
      secondaryConnectionString: pulumi.decodeOptional(
        map['secondaryConnectionString'],
        pulumi.decodeString,
      ),
      serverPort: pulumi.decodeOptional(map['serverPort'], pulumi.decodeInt),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tlsClientCertEnabled: pulumi.decodeOptional(
        map['tlsClientCertEnabled'],
        pulumi.decodeBool,
      ),
      version: pulumi.decodeOptional(map['version'], pulumi.decodeString),
    );
  }
}
