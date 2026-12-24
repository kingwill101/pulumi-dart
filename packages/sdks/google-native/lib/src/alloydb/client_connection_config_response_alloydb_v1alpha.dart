// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_config_response_alloydb_v1alpha.dart';

/// Client connection configuration
class const ClientConnectionConfigResponseAlloydbV1alpha({
  /// Optional. Configuration to enforce connectors only (ex: AuthProxy) connections to the database.
  required final pulumi.Input<bool> requireConnectors,

  /// Optional. SSL config option for this instance.
  required final pulumi.Input<SslConfigResponseAlloydbV1alpha> sslConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requireConnectors': requireConnectors,
      'sslConfig':
          pulumi.Input.mapInputValue<
            SslConfigResponseAlloydbV1alpha,
            Map<String, dynamic>
          >(sslConfig, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      requireConnectors: pulumi.decodeInput(
        map['requireConnectors'],
        pulumi.decodeBool,
      ),
      sslConfig: pulumi.decodeObjectInput(
        map['sslConfig'],
        SslConfigResponseAlloydbV1alpha.fromMap,
      ),
    );
  }
}
