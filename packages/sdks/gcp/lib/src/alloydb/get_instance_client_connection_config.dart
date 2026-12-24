// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_instance_client_connection_config_ssl_config.dart';

class const GetInstanceClientConnectionConfig({
  /// Configuration to enforce connectors only (ex: AuthProxy) connections to the database.
  required final pulumi.Input<bool> requireConnectors,

  /// SSL config option for this instance.
  required final pulumi.Input<List<GetInstanceClientConnectionConfigSslConfig>>
  sslConfigs,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requireConnectors': requireConnectors,
      'sslConfigs':
          pulumi.Input.mapInputValue<
            List<GetInstanceClientConnectionConfigSslConfig>,
            List<Map<String, dynamic>>
          >(
            sslConfigs,
            (value) =>
                pulumi.Input.encodeList<
                  GetInstanceClientConnectionConfigSslConfig,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requireConnectors: pulumi.decodeInput(
        map['requireConnectors'],
        pulumi.decodeBool,
      ),
      sslConfigs: pulumi.decodeInput(
        map['sslConfigs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetInstanceClientConnectionConfigSslConfig.fromMap,
        ),
      ),
    );
  }
}
