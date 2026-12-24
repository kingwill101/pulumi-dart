// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_broker_kubernetes_authentication_response.dart';

/// Mqtt Local Broker Authentication details. Only one method at a time is supported. Default - kubernetes authentication
class const LocalBrokerAuthenticationMethodsResponse({
  /// Kubernetes local broker authentication method.
  required final pulumi.Input<LocalBrokerKubernetesAuthenticationResponse>
  kubernetes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetes':
          pulumi.Input.mapInputValue<
            LocalBrokerKubernetesAuthenticationResponse,
            Map<String, dynamic>
          >(kubernetes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetes: pulumi.decodeObjectInput(
        map['kubernetes'],
        LocalBrokerKubernetesAuthenticationResponse.fromMap,
      ),
    );
  }
}
