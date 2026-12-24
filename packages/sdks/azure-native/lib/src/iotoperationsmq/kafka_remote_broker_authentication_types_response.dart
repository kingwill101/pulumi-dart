// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_x509_authentication_response.dart';
import 'managed_identity_authentication_response.dart';
import 'sasl_remote_broker_basic_authentication_response.dart';

/// Kafka RemoteBrokerConnection Authentication types. NOTE - Enum only one method is allowed to be passed.
class const KafkaRemoteBrokerAuthenticationTypesResponse({
  /// Sasl remote broker authentication method.
  final pulumi.Input<SaslRemoteBrokerBasicAuthenticationResponse?>? sasl,

  /// Managed identity remote broker authentication method.
  final pulumi.Input<ManagedIdentityAuthenticationResponse?>?
  systemAssignedManagedIdentity,

  /// X509 remote broker authentication method.
  final pulumi.Input<KafkaX509AuthenticationResponse?>? x509,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sasl':
          ?pulumi.Input.mapOptionalInputValue<
            SaslRemoteBrokerBasicAuthenticationResponse,
            Map<String, dynamic>
          >(sasl, (value) => value.toMap()),
      'systemAssignedManagedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentityAuthenticationResponse,
            Map<String, dynamic>
          >(systemAssignedManagedIdentity, (value) => value.toMap()),
      'x509':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaX509AuthenticationResponse,
            Map<String, dynamic>
          >(x509, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasl: pulumi.decodeOptionalObjectInput(
        map['sasl'],
        SaslRemoteBrokerBasicAuthenticationResponse.fromMap,
      ),
      systemAssignedManagedIdentity: pulumi.decodeOptionalObjectInput(
        map['systemAssignedManagedIdentity'],
        ManagedIdentityAuthenticationResponse.fromMap,
      ),
      x509: pulumi.decodeOptionalObjectInput(
        map['x509'],
        KafkaX509AuthenticationResponse.fromMap,
      ),
    );
  }
}
