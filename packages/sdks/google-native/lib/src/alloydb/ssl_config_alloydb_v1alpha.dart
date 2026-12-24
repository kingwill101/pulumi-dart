// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_config_ca_source_alloydb_v1alpha.dart';
import 'ssl_config_ssl_mode_alloydb_v1alpha.dart';

/// SSL configuration.
class const SslConfigAlloydbV1alpha({
  /// Optional. Certificate Authority (CA) source. Only CA_SOURCE_MANAGED is supported currently, and is the default value.
  final pulumi.Input<SslConfigCaSourceAlloydbV1alpha?>? caSource,

  /// Optional. SSL mode. Specifies client-server SSL/TLS connection behavior.
  final pulumi.Input<SslConfigSslModeAlloydbV1alpha?>? sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caSource':
          ?pulumi.Input.mapOptionalInputValue<
            SslConfigCaSourceAlloydbV1alpha,
            String
          >(caSource, (value) => value.wireValue),
      'sslMode':
          ?pulumi.Input.mapOptionalInputValue<
            SslConfigSslModeAlloydbV1alpha,
            String
          >(sslMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caSource: pulumi.decodeEnumOptionalInput(
        map['caSource'],
        SslConfigCaSourceAlloydbV1alpha.fromValue,
      ),
      sslMode: pulumi.decodeEnumOptionalInput(
        map['sslMode'],
        SslConfigSslModeAlloydbV1alpha.fromValue,
      ),
    );
  }
}
