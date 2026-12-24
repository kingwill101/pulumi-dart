// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_cluster_client_authentication_sasl.dart';

class const ServerlessClusterClientAuthentication({
  /// Details for client authentication using SASL. See `sasl` Block below.
  required final pulumi.Input<ServerlessClusterClientAuthenticationSasl> sasl,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sasl':
          pulumi.Input.mapInputValue<
            ServerlessClusterClientAuthenticationSasl,
            Map<String, dynamic>
          >(sasl, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasl: pulumi.decodeObjectInput(
        map['sasl'],
        ServerlessClusterClientAuthenticationSasl.fromMap,
      ),
    );
  }
}
