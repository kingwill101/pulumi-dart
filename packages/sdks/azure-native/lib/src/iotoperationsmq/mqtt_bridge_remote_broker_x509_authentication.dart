// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'key_vault_certificate_properties.dart';

/// MqttBridge RemoteBroker X509 Authentication properties.
class const MqttBridgeRemoteBrokerX509Authentication({
  /// Keyvault X509 secret properties.
  final pulumi.Input<KeyVaultCertificateProperties?>? keyVault,

  /// Secret where cert details are stored.
  final pulumi.Input<String?>? secretName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'keyVault':
          ?pulumi.Input.mapOptionalInputValue<
            KeyVaultCertificateProperties,
            Map<String, dynamic>
          >(keyVault, (value) => value.toMap()),
      'secretName': ?secretName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      keyVault: pulumi.decodeOptionalObjectInput(
        map['keyVault'],
        KeyVaultCertificateProperties.fromMap,
      ),
      secretName: pulumi.decodeOptionalInput(
        map['secretName'],
        pulumi.decodeString,
      ),
    );
  }
}
