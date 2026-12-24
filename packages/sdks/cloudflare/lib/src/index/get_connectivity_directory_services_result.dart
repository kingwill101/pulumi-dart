// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_connectivity_directory_services_result_host.dart';
import 'get_connectivity_directory_services_result_tls_settings.dart';

class const GetConnectivityDirectoryServicesResult({
  /// Available values: "postgresql", "mysql".
  required final pulumi.Input<String> appProtocol,
  required final pulumi.Input<String> createdAt,
  required final pulumi.Input<GetConnectivityDirectoryServicesResultHost> host,
  required final pulumi.Input<int> httpPort,
  required final pulumi.Input<int> httpsPort,
  required final pulumi.Input<String> name,
  required final pulumi.Input<String> serviceId,
  required final pulumi.Input<int> tcpPort,

  /// TLS settings for a connectivity service.
  required final pulumi.Input<GetConnectivityDirectoryServicesResultTlsSettings>
  tlsSettings,

  /// Available values: "tcp", "http".
  required final pulumi.Input<String> type,
  required final pulumi.Input<String> updatedAt,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appProtocol': appProtocol,
      'createdAt': createdAt,
      'host':
          pulumi.Input.mapInputValue<
            GetConnectivityDirectoryServicesResultHost,
            Map<String, dynamic>
          >(host, (value) => value.toMap()),
      'httpPort': httpPort,
      'httpsPort': httpsPort,
      'name': name,
      'serviceId': serviceId,
      'tcpPort': tcpPort,
      'tlsSettings':
          pulumi.Input.mapInputValue<
            GetConnectivityDirectoryServicesResultTlsSettings,
            Map<String, dynamic>
          >(tlsSettings, (value) => value.toMap()),
      'type': type,
      'updatedAt': updatedAt,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appProtocol: pulumi.decodeInput(map['appProtocol'], pulumi.decodeString),
      createdAt: pulumi.decodeInput(map['createdAt'], pulumi.decodeString),
      host: pulumi.decodeObjectInput(
        map['host'],
        GetConnectivityDirectoryServicesResultHost.fromMap,
      ),
      httpPort: pulumi.decodeInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeInput(map['httpsPort'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      serviceId: pulumi.decodeInput(map['serviceId'], pulumi.decodeString),
      tcpPort: pulumi.decodeInput(map['tcpPort'], pulumi.decodeInt),
      tlsSettings: pulumi.decodeObjectInput(
        map['tlsSettings'],
        GetConnectivityDirectoryServicesResultTlsSettings.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
      updatedAt: pulumi.decodeInput(map['updatedAt'], pulumi.decodeString),
    );
  }
}
