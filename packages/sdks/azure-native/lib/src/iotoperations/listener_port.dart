// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'tls_cert_method.dart';

/// Defines a TCP port on which a `BrokerListener` listens.
class ListenerPort {
  /// Reference to client authentication settings. Omit to disable authentication.
  final pulumi.Input<String?>? authenticationRef;

  /// Reference to client authorization settings. Omit to disable authorization.
  final pulumi.Input<String?>? authorizationRef;

  /// Kubernetes node port. Only relevant when this port is associated with a `NodePort` listener.
  final pulumi.Input<int?>? nodePort;

  /// TCP port for accepting client connections.
  final pulumi.Input<int> port;

  /// Protocol to use for client connections.
  final pulumi.Input<dynamic>? protocol;

  /// TLS server certificate settings for this port. Omit to disable TLS.
  final pulumi.Input<TlsCertMethod?>? tls;

  /// Creates a new [ListenerPort].
  /// [authenticationRef] Reference to client authentication settings. Omit to disable authentication.
  /// [authorizationRef] Reference to client authorization settings. Omit to disable authorization.
  /// [nodePort] Kubernetes node port. Only relevant when this port is associated with a `NodePort` listener.
  /// [port] TCP port for accepting client connections.
  /// [protocol] Protocol to use for client connections.
  /// [tls] TLS server certificate settings for this port. Omit to disable TLS.
  new({
    this.authenticationRef,
    this.authorizationRef,
    this.nodePort,
    required this.port,
    pulumi.Input<dynamic>? protocol,
    this.tls,
  }) : protocol = protocol ?? pulumi.Input.fromValue('Mqtt');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authenticationRef': ?authenticationRef,
      'authorizationRef': ?authorizationRef,
      'nodePort': ?nodePort,
      'port': port,
      'protocol': ?protocol,
      'tls':
          ?pulumi.Input.mapOptionalInputValue<
            TlsCertMethod,
            Map<String, dynamic>
          >(tls, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authenticationRef: pulumi.decodeOptionalInput(
        map['authenticationRef'],
        pulumi.decodeString,
      ),
      authorizationRef: pulumi.decodeOptionalInput(
        map['authorizationRef'],
        pulumi.decodeString,
      ),
      nodePort: pulumi.decodeOptionalInput(map['nodePort'], pulumi.decodeInt),
      port: pulumi.decodeInput(map['port'], pulumi.decodeInt),
      protocol: pulumi.decodeOptionalInput(map['protocol'], (value) => value),
      tls: pulumi.decodeOptionalObjectInput(map['tls'], TlsCertMethod.fromMap),
    );
  }
}
