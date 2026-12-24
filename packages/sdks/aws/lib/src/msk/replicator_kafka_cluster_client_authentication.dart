// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'replicator_kafka_cluster_client_authentication_mtls.dart';
import 'replicator_kafka_cluster_client_authentication_sasl_scram.dart';

class const ReplicatorKafkaClusterClientAuthentication({
  /// Details of the mTLS client authentication used by the Kafka cluster. See `mtls` Block below.
  final pulumi.Input<ReplicatorKafkaClusterClientAuthenticationMtls?>? mtls,

  /// Details of the SASL/SCRAM client authentication used by the Kafka cluster. See `saslScram` Block below.
  final pulumi.Input<ReplicatorKafkaClusterClientAuthenticationSaslScram?>?
  saslScram,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'mtls':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorKafkaClusterClientAuthenticationMtls,
            Map<String, dynamic>
          >(mtls, (value) => value.toMap()),
      'saslScram':
          ?pulumi.Input.mapOptionalInputValue<
            ReplicatorKafkaClusterClientAuthenticationSaslScram,
            Map<String, dynamic>
          >(saslScram, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      mtls: pulumi.decodeOptionalObjectInput(
        map['mtls'],
        ReplicatorKafkaClusterClientAuthenticationMtls.fromMap,
      ),
      saslScram: pulumi.decodeOptionalObjectInput(
        map['saslScram'],
        ReplicatorKafkaClusterClientAuthenticationSaslScram.fromMap,
      ),
    );
  }
}
