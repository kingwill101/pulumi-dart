// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ssl_config_ca_source.dart';
import 'ssl_config_ssl_mode.dart';

/// SSL configuration.
class const SslConfig({
  /// Optional. Certificate Authority (CA) source. Only CA_SOURCE_MANAGED is supported currently, and is the default value.
  final pulumi.Input<SslConfigCaSource?>? caSource,

  /// Optional. SSL mode. Specifies client-server SSL/TLS connection behavior.
  final pulumi.Input<SslConfigSslMode?>? sslMode,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'caSource':
          ?pulumi.Input.mapOptionalInputValue<SslConfigCaSource, String>(
            caSource,
            (value) => value.wireValue,
          ),
      'sslMode': ?pulumi.Input.mapOptionalInputValue<SslConfigSslMode, String>(
        sslMode,
        (value) => value.wireValue,
      ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      caSource: pulumi.decodeEnumOptionalInput(
        map['caSource'],
        SslConfigCaSource.fromValue,
      ),
      sslMode: pulumi.decodeEnumOptionalInput(
        map['sslMode'],
        SslConfigSslMode.fromValue,
      ),
    );
  }
}
