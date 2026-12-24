// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_crypto_alias.dart';
import 'domain_devices_crypto_backend.dart';

class const DomainDevicesCrypto({
  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesCryptoAlias?>? alias,

  /// Sets the backend configuration for the crypto device.
  final pulumi.Input<DomainDevicesCryptoBackend?>? backend,

  /// Specifies the model type for the crypto device.
  final pulumi.Input<String?>? model,

  /// Sets the type attribute for the crypto device.
  final pulumi.Input<String?>? type,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesCryptoAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'backend':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesCryptoBackend,
            Map<String, dynamic>
          >(backend, (value) => value.toMap()),
      'model': ?model,
      'type': ?type,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesCryptoAlias.fromMap,
      ),
      backend: pulumi.decodeOptionalObjectInput(
        map['backend'],
        DomainDevicesCryptoBackend.fromMap,
      ),
      model: pulumi.decodeOptionalInput(map['model'], pulumi.decodeString),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
    );
  }
}
