// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'cert_manager_cert_options.dart';
import 'client_config.dart';

/// Broker Advanced Settings
class AdvancedSettings {
  /// Configurations related to All Clients.
  final pulumi.Input<ClientConfig?>? clients;

  /// The setting to enable or disable encryption of internal Traffic.
  final pulumi.Input<dynamic>? encryptInternalTraffic;

  /// Certificate rotation and private key configuration.
  final pulumi.Input<CertManagerCertOptions?>? internalCerts;

  /// Creates a new [AdvancedSettings].
  /// [clients] Configurations related to All Clients.
  /// [encryptInternalTraffic] The setting to enable or disable encryption of internal Traffic.
  /// [internalCerts] Certificate rotation and private key configuration.
  new({
    this.clients,
    pulumi.Input<dynamic>? encryptInternalTraffic,
    this.internalCerts,
  }) : encryptInternalTraffic =
           encryptInternalTraffic ?? pulumi.Input.fromValue('Enabled');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'clients':
          ?pulumi.Input.mapOptionalInputValue<
            ClientConfig,
            Map<String, dynamic>
          >(clients, (value) => value.toMap()),
      'encryptInternalTraffic': ?encryptInternalTraffic,
      'internalCerts':
          ?pulumi.Input.mapOptionalInputValue<
            CertManagerCertOptions,
            Map<String, dynamic>
          >(internalCerts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      clients: pulumi.decodeOptionalObjectInput(
        map['clients'],
        ClientConfig.fromMap,
      ),
      encryptInternalTraffic: pulumi.decodeOptionalInput(
        map['encryptInternalTraffic'],
        (value) => value,
      ),
      internalCerts: pulumi.decodeOptionalObjectInput(
        map['internalCerts'],
        CertManagerCertOptions.fromMap,
      ),
    );
  }
}
