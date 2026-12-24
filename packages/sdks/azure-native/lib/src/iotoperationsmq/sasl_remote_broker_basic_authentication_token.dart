// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'kafka_token_key_vault_properties.dart';

/// Kafka RemoteBrokerConnection Sasl Authentication token properties. NOTE - Enum only one method is allowed to be passed.
class const SaslRemoteBrokerBasicAuthenticationToken({
  /// Keyvault token keyvault secret properties.
  final pulumi.Input<KafkaTokenKeyVaultProperties?>? keyVault,

  /// Secret where cert details are stored.
  final pulumi.Input<String?>? secretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVault':
          ?pulumi.Input.mapOptionalInputValue<
            KafkaTokenKeyVaultProperties,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'secretName': ?secretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVault: pulumi.decodeOptionalObjectInput(
        map['keyVault'],
        KafkaTokenKeyVaultProperties.fromMap,
      ),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
    );
  }
}
