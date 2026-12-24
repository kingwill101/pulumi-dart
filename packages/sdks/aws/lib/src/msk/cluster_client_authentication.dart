// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cluster_client_authentication_sasl.dart';
import 'cluster_client_authentication_tls.dart';

class const ClusterClientAuthentication({
  /// Configuration block for specifying SASL client authentication. See `sasl` Block below.
  final pulumi.Input<ClusterClientAuthenticationSasl?>? sasl,

  /// Configuration block for specifying TLS client authentication. See `tls` Block below.
  final pulumi.Input<ClusterClientAuthenticationTls?>? tls,

  /// Whether to enable unauthenticated access.
  final pulumi.Input<bool?>? unauthenticated,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sasl':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClientAuthenticationSasl,
            Map<String, dynamic>
          >(sasl, (value) => value.toMap()),
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            ClusterClientAuthenticationTls,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
      'unauthenticated': ?unauthenticated,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasl: pulumi.decodeOptionalObjectInput(
        map['sasl'],
        ClusterClientAuthenticationSasl.fromMap,
      ),
      tls: pulumi.decodeOptionalObjectInput(
        map['tls'],
        ClusterClientAuthenticationTls.fromMap,
      ),
      unauthenticated: pulumi.decodeOptionalInput(
        map['unauthenticated'],
        pulumi.decodeBool,
      ),
    );
  }
}
