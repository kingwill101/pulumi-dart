// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'serverless_cluster_client_authentication_sasl_iam.dart';

class const ServerlessClusterClientAuthenticationSasl({
  /// Details for client authentication using IAM. See `iam` Block below.
  required final pulumi.Input<ServerlessClusterClientAuthenticationSaslIam> iam,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iam':
          pulumi.Input.mapInputValue<
            ServerlessClusterClientAuthenticationSaslIam,
            Map<String, dynamic>
          >(iam, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iam: pulumi.decodeObjectInput(
        map['iam'],
        ServerlessClusterClientAuthenticationSaslIam.fromMap,
      ),
    );
  }
}
