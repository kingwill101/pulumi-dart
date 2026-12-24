// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connectivity_directory_service_host.dart';
import 'connectivity_directory_service_tls_settings.dart';

/// Input properties used for looking up and filtering ConnectivityDirectoryService resources.
class const ConnectivityDirectoryServiceState({
  /// Account identifier
  final pulumi.Input<String?>? accountId,

  /// Available values: "postgresql", "mysql".
  final pulumi.Input<String?>? appProtocol,
  final pulumi.Input<String?>? createdAt,
  final pulumi.Input<ConnectivityDirectoryServiceHost?>? host,
  final pulumi.Input<int?>? httpPort,
  final pulumi.Input<int?>? httpsPort,
  final pulumi.Input<String?>? name,
  final pulumi.Input<String?>? serviceId,
  final pulumi.Input<int?>? tcpPort,

  /// TLS settings for a connectivity service.
  final pulumi.Input<ConnectivityDirectoryServiceTlsSettings?>? tlsSettings,

  /// Available values: "tcp", "http".
  final pulumi.Input<String?>? type,
  final pulumi.Input<String?>? updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': ?accountId,
      'appProtocol': ?appProtocol,
      'createdAt': ?createdAt,
      'host':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectivityDirectoryServiceHost,
            Map<String, dynamic>
          >(host, (value) => value.toMap()),
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'name': ?name,
      'serviceId': ?serviceId,
      'tcpPort': ?tcpPort,
      'tlsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectivityDirectoryServiceTlsSettings,
            Map<String, dynamic>
          >(tlsSettings, (value) => value.toMap()),
      'type': ?type,
      'updatedAt': ?updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeOptionalInput(
        map['accountId'],
        pulumi.decodeString,
      ),
      appProtocol: pulumi.decodeOptionalInput(
        map['appProtocol'],
        pulumi.decodeString,
      ),
      createdAt: pulumi.decodeOptionalInput(
        map['createdAt'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalObjectInput(
        map['host'],
        ConnectivityDirectoryServiceHost.fromMap,
      ),
      httpPort: pulumi.decodeOptionalInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeOptionalInput(map['httpsPort'], pulumi.decodeInt),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      serviceId: pulumi.decodeOptionalInput(
        map['serviceId'],
        pulumi.decodeString,
      ),
      tcpPort: pulumi.decodeOptionalInput(map['tcpPort'], pulumi.decodeInt),
      tlsSettings: pulumi.decodeOptionalObjectInput(
        map['tlsSettings'],
        ConnectivityDirectoryServiceTlsSettings.fromMap,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeOptionalInput(
        map['updatedAt'],
        pulumi.decodeString,
      ),
    );
  }
}
