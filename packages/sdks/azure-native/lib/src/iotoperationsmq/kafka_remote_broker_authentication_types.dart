// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_x509_authentication.dart';
import 'managed_identity_authentication.dart';
import 'sasl_remote_broker_basic_authentication.dart';

/// Kafka RemoteBrokerConnection Authentication types. NOTE - Enum only one method is allowed to be passed.
class const KafkaRemoteBrokerAuthenticationTypes({
  /// Sasl remote broker authentication method.
  final pulumi.Input<SaslRemoteBrokerBasicAuthentication?>? sasl,

  /// Managed identity remote broker authentication method.
  final pulumi.Input<ManagedIdentityAuthentication?>?
  systemAssignedManagedIdentity,

  /// X509 remote broker authentication method.
  final pulumi.Input<KafkaX509Authentication?>? x509,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'sasl':
          ?pulumi.Input.mapOptionalInputValue<
            SaslRemoteBrokerBasicAuthentication,
            Map<String, dynamic>
          >(sasl, (value) => value.toMap()),
      'systemAssignedManagedIdentity':
          ?pulumi.Input.mapOptionalInputValue<
            ManagedIdentityAuthentication,
            Map<String, dynamic>
          >(systemAssignedManagedIdentity, (value) => value.toMap()),
      'x509':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaX509Authentication,
            Map<String, dynamic>
          >(x509, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sasl: pulumi.decodeOptionalObjectInput(
        map['sasl'],
        SaslRemoteBrokerBasicAuthentication.fromMap,
      ),
      systemAssignedManagedIdentity: pulumi.decodeOptionalObjectInput(
        map['systemAssignedManagedIdentity'],
        ManagedIdentityAuthentication.fromMap,
      ),
      x509: pulumi.decodeOptionalObjectInput(
        map['x509'],
        KafkaX509Authentication.fromMap,
      ),
    );
  }
}
