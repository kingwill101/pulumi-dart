// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getService.
class const GetServiceResult({
  /// Is aad auth enabled for this SignalR service?
  final bool? aadAuthEnabled,

  /// The FQDN of the SignalR service.
  final String? hostname,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The publicly accessible IP of the SignalR service.
  final String? ipAddress,

  /// Is local auth enable for this SignalR serviced?
  final bool? localAuthEnabled,

  /// Specifies the supported Azure location where the SignalR service exists.
  final String? location,
  final String? name,

  /// The primary access key of the SignalR service.
  final String? primaryAccessKey,

  /// The primary connection string of the SignalR service.
  final String? primaryConnectionString,

  /// Is public network access enabled for this SignalR service?
  final bool? publicNetworkAccessEnabled,

  /// The publicly accessible port of the SignalR service which is designed for browser/client use.
  final int? publicPort,
  final String? resourceGroupName,

  /// The secondary access key of the SignalR service.
  final String? secondaryAccessKey,

  /// The secondary connection string of the SignalR service.
  final String? secondaryConnectionString,

  /// The publicly accessible port of the SignalR service which is designed for customer server side use.
  final int? serverPort,

  /// The serverless connection timeout of this SignalR service.
  final int? serverlessConnectionTimeoutInSeconds,
  final Map<String, String>? tags,

  /// Is tls client cert enabled for this SignalR service?
  final bool? tlsClientCertEnabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aadAuthEnabled': ?aadAuthEnabled,
      'hostname': ?hostname,
      'id': ?id,
      'ipAddress': ?ipAddress,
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
      'serverlessConnectionTimeoutInSeconds':
          ?serverlessConnectionTimeoutInSeconds,
      'tags': ?tags,
      'tlsClientCertEnabled': ?tlsClientCertEnabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aadAuthEnabled: pulumi.decodeOptional(
        map['aadAuthEnabled'],
        pulumi.decodeBool,
      ),
      hostname: pulumi.decodeOptional(map['hostname'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      ipAddress: pulumi.decodeOptional(map['ipAddress'], pulumi.decodeString),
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
      serverlessConnectionTimeoutInSeconds: pulumi.decodeOptional(
        map['serverlessConnectionTimeoutInSeconds'],
        pulumi.decodeInt,
      ),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tlsClientCertEnabled: pulumi.decodeOptional(
        map['tlsClientCertEnabled'],
        pulumi.decodeBool,
      ),
    );
  }
}
