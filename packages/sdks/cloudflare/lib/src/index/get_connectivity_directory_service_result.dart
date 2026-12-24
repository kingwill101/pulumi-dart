// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connectivity_directory_service_filter.dart';
import 'get_connectivity_directory_service_host.dart';
import 'get_connectivity_directory_service_tls_settings.dart';

/// Result data returned by getConnectivityDirectoryService.
class const GetConnectivityDirectoryServiceResult({
  final String? accountId,

  /// Available values: "postgresql", "mysql".
  final String? appProtocol,
  final String? createdAt,
  final GetConnectivityDirectoryServiceFilter? filter,
  final GetConnectivityDirectoryServiceHost? host,
  final int? httpPort,
  final int? httpsPort,

  /// The ID of this resource.
  final String? id,
  final String? name,
  final String? serviceId,
  final int? tcpPort,

  /// TLS settings for a connectivity service.
  final GetConnectivityDirectoryServiceTlsSettings? tlsSettings,

  /// Available values: "tcp", "http".
  final String? type,
  final String? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appProtocol': ?appProtocol,
      'createdAt': ?createdAt,
      'filter': ?filter?.toMap(),
      'host': ?host?.toMap(),
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'id': ?id,
      'name': ?name,
      'serviceId': ?serviceId,
      'tcpPort': ?tcpPort,
      'tlsSettings': ?tlsSettings?.toMap(),
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptional(map['accountId'], pulumi.decodeString),
      appProtocol: pulumi.decodeOptional(
        map['appProtocol'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptional(map['createdAt'], pulumi.decodeString),
      filter: pulumi.decodeNullableObject(
        map['filter'],
        GetConnectivityDirectoryServiceFilter.fromMap,
      ),
      host: pulumi.decodeNullableObject(
        map['host'],
        GetConnectivityDirectoryServiceHost.fromMap,
      ),
      httpPort: pulumi.decodeOptional(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeOptional(map['httpsPort'], pulumi.decodeInt),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      serviceId: pulumi.decodeOptional(map['serviceId'], pulumi.decodeString),
      tcpPort: pulumi.decodeOptional(map['tcpPort'], pulumi.decodeInt),
      tlsSettings: pulumi.decodeNullableObject(
        map['tlsSettings'],
        GetConnectivityDirectoryServiceTlsSettings.fromMap,
      ),
      type: pulumi.decodeOptional(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptional(map['updatedAt'], pulumi.decodeString),
    );
  }
}
