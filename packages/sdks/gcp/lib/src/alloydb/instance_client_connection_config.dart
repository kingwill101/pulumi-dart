// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'instance_client_connection_config_ssl_config.dart';

class const InstanceClientConnectionConfig({
  /// Configuration to enforce connectors only (ex: AuthProxy) connections to the database.
  final pulumi.Input<bool?>? requireConnectors,

  /// SSL config option for this instance.
  /// Structure is documented below.
  final pulumi.Input<InstanceClientConnectionConfigSslConfig?>? sslConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requireConnectors': ?requireConnectors,
      'sslConfig':
          ?pulumi.Input.mapOptionalInputValue<
            InstanceClientConnectionConfigSslConfig,
            Map<String, dynamic>
          >(sslConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requireConnectors: pulumi.decodeOptionalInput(
        map['requireConnectors'],
        pulumi.decodeBool,
      ),
      sslConfig: pulumi.decodeOptionalObjectInput(
        map['sslConfig'],
        InstanceClientConnectionConfigSslConfig.fromMap,
      ),
    );
  }
}
