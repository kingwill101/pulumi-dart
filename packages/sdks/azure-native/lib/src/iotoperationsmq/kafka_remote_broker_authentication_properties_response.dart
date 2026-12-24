// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_remote_broker_authentication_types_response.dart';

/// Kafka RemoteBrokerConnection Authentication methods
class const KafkaRemoteBrokerAuthenticationPropertiesResponse({
  /// The type of authentication to use for Kafka remote broker.
  final pulumi.Input<KafkaRemoteBrokerAuthenticationTypesResponse?>? authType,

  /// If authentication is enabled for Kafka remote broker.
  required final pulumi.Input<bool> enabled,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'authType':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaRemoteBrokerAuthenticationTypesResponse,
            Map<String, dynamic>
          >(authType, (value) => value.toMap()),
      'enabled': enabled,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      authType: pulumi.decodeOptionalObjectInput(
        map['authType'],
        KafkaRemoteBrokerAuthenticationTypesResponse.fromMap,
      ),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
    );
  }
}
