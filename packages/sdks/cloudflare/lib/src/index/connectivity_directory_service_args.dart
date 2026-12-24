// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connectivity_directory_service_host.dart';
import 'connectivity_directory_service_tls_settings.dart';

/// {@template pulumi_index_connectivity_directory_service_connectivity_directory_service_args_doc}
/// The set of arguments for ConnectivityDirectoryService.
/// {@endtemplate}
/// {@macro pulumi_index_connectivity_directory_service_connectivity_directory_service_args_doc}
class const ConnectivityDirectoryServiceArgs({
  /// Account identifier
  required final pulumi.Input<String> accountId,

  /// Available values: "postgresql", "mysql".
  final pulumi.Input<String?>? appProtocol,
  required final pulumi.Input<ConnectivityDirectoryServiceHost> host,
  final pulumi.Input<int?>? httpPort,
  final pulumi.Input<int?>? httpsPort,
  required final pulumi.Input<String> name,
  final pulumi.Input<int?>? tcpPort,

  /// TLS settings for a connectivity service.
  final pulumi.Input<ConnectivityDirectoryServiceTlsSettings?>? tlsSettings,

  /// Available values: "tcp", "http".
  required final pulumi.Input<String> type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'accountId': accountId,
      'appProtocol': ?appProtocol,
      'host':
          pulumi.Input.mapInputValue<
            ConnectivityDirectoryServiceHost,
            Map<String, dynamic>
          >(host, (value) => value.toMap()),
      'httpPort': ?httpPort,
      'httpsPort': ?httpsPort,
      'name': name,
      'tcpPort': ?tcpPort,
      'tlsSettings':
          ?pulumi.Input.mapOptionalInputValue<
            ConnectivityDirectoryServiceTlsSettings,
            Map<String, dynamic>
          >(tlsSettings, (value) => value.toMap()),
      'type': type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      accountId: pulumi.decodeInput(map['accountId'], pulumi.decodeString),
      appProtocol: pulumi.decodeOptionalInput(
        map['appProtocol'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeObjectInput(
        map['host'],
        ConnectivityDirectoryServiceHost.fromMap,
      ),
      httpPort: pulumi.decodeOptionalInput(map['httpPort'], pulumi.decodeInt),
      httpsPort: pulumi.decodeOptionalInput(map['httpsPort'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      tcpPort: pulumi.decodeOptionalInput(map['tcpPort'], pulumi.decodeInt),
      tlsSettings: pulumi.decodeOptionalObjectInput(
        map['tlsSettings'],
        ConnectivityDirectoryServiceTlsSettings.fromMap,
      ),
      type: pulumi.decodeInput(map['type'], pulumi.decodeString),
    );
  }
}
