// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sasl_remote_broker_basic_authentication_token.dart';

/// Kafka RemoteBrokerConnection Sasl Authentication properties.
class const SaslRemoteBrokerBasicAuthentication({
  /// Sasl Mechanism for remote broker authentication.
  required final pulumi.Input<dynamic> saslType,

  /// Sasl token for remote broker authentication.
  required final pulumi.Input<SaslRemoteBrokerBasicAuthenticationToken> token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'saslType': saslType,
      'token':
          pulumi.Input.mapInputValue<
            SaslRemoteBrokerBasicAuthenticationToken,
            Map<String, dynamic>
          >(token, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      saslType: pulumi.decodeInput(map['saslType'], (value) => value),
      token: pulumi.decodeObjectInput(
        map['token'],
        SaslRemoteBrokerBasicAuthenticationToken.fromMap,
      ),
    );
  }
}
