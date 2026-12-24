// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_properties_response.dart';

/// The login server properties of the connected registry.
class const LoginServerPropertiesResponse({
  /// The host of the connected registry. Can be FQDN or IP.
  required final pulumi.Input<String> host,

  /// The TLS properties of the connected registry login server.
  required final pulumi.Input<TlsPropertiesResponse> tls,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'host': host,
      'tls':
          pulumi.Input.mapInputValue<
            TlsPropertiesResponse,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      host: pulumi.decodeInput(map['host'], pulumi.decodeString),
      tls: pulumi.decodeObjectInput(map['tls'], TlsPropertiesResponse.fromMap),
    );
  }
}
