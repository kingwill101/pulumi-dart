// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_config_ca_source_alloydb_v1beta.dart';
import 'ssl_config_ssl_mode_alloydb_v1beta.dart';

/// SSL configuration.
class const SslConfigAlloydbV1beta({
  /// Optional. Certificate Authority (CA) source. Only CA_SOURCE_MANAGED is supported currently, and is the default value.
  final pulumi.Input<SslConfigCaSourceAlloydbV1beta?>? caSource,

  /// Optional. SSL mode. Specifies client-server SSL/TLS connection behavior.
  final pulumi.Input<SslConfigSslModeAlloydbV1beta?>? sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caSource':
          ?pulumi.Input.mapOptionalInputValue<
            SslConfigCaSourceAlloydbV1beta,
            String
          >(caSource, (value) => value.wireValue),
      'sslMode':
          ?pulumi.Input.mapOptionalInputValue<
            SslConfigSslModeAlloydbV1beta,
            String
          >(sslMode, (value) => value.wireValue),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caSource: pulumi.decodeEnumOptionalInput(
        map['caSource'],
        SslConfigCaSourceAlloydbV1beta.fromValue,
      ),
      sslMode: pulumi.decodeEnumOptionalInput(
        map['sslMode'],
        SslConfigSslModeAlloydbV1beta.fromValue,
      ),
    );
  }
}
