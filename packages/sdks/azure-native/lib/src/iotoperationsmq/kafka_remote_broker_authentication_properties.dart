// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_remote_broker_authentication_types.dart';

/// Kafka RemoteBrokerConnection Authentication methods
class const KafkaRemoteBrokerAuthenticationProperties({
  /// The type of authentication to use for Kafka remote broker.
  final pulumi.Input<KafkaRemoteBrokerAuthenticationTypes?>? authType,

  /// If authentication is enabled for Kafka remote broker.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaRemoteBrokerAuthenticationTypes,
            Map<String, dynamic>
          >(authType, (value) => value.toMap()),
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authType: pulumi.decodeOptionalObjectInput(
        map['authType'],
        KafkaRemoteBrokerAuthenticationTypes.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
