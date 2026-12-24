// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_config_alloydb_v1beta.dart';

/// Client connection configuration
class const ClientConnectionConfigAlloydbV1beta({
  /// Optional. Configuration to enforce connectors only (ex: AuthProxy) connections to the database.
  final pulumi.Input<bool?>? requireConnectors,

  /// Optional. SSL config option for this instance.
  final pulumi.Input<SslConfigAlloydbV1beta?>? sslConfig,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'requireConnectors': ?requireConnectors,
      'sslConfig':
          ?pulumi.Input.mapOptionalInputValue<
            SslConfigAlloydbV1beta,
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
        SslConfigAlloydbV1beta.fromMap,
      ),
    );
  }
}
