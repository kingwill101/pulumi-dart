// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'local_broker_kubernetes_authentication.dart';

/// Mqtt Local Broker Authentication details. Only one method at a time is supported. Default - kubernetes authentication
class const LocalBrokerAuthenticationMethods({
  /// Kubernetes local broker authentication method.
  required final pulumi.Input<LocalBrokerKubernetesAuthentication> kubernetes,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kubernetes':
          pulumi.Input.mapInputValue<
            LocalBrokerKubernetesAuthentication,
            Map<String, dynamic>
          >(kubernetes, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kubernetes: pulumi.decodeObjectInput(
        map['kubernetes'],
        LocalBrokerKubernetesAuthentication.fromMap,
      ),
    );
  }
}
