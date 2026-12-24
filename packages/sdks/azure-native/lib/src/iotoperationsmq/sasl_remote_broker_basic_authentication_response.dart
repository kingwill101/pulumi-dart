// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'sasl_remote_broker_basic_authentication_token_response.dart';

/// Kafka RemoteBrokerConnection Sasl Authentication properties.
class const SaslRemoteBrokerBasicAuthenticationResponse({
  /// Sasl Mechanism for remote broker authentication.
  required final pulumi.Input<String> saslType,

  /// Sasl token for remote broker authentication.
  required final pulumi.Input<SaslRemoteBrokerBasicAuthenticationTokenResponse>
  token,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'saslType': saslType,
      'token':
          pulumi.Input.mapInputValue<
            SaslRemoteBrokerBasicAuthenticationTokenResponse,
            Map<String, dynamic>
          >(token, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      saslType: pulumi.decodeInput(map['saslType'], pulumi.decodeString),
      token: pulumi.decodeObjectInput(
        map['token'],
        SaslRemoteBrokerBasicAuthenticationTokenResponse.fromMap,
      ),
    );
  }
}
