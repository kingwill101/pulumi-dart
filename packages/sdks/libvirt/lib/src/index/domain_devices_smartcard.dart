// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_smartcard_acpi.dart';
import 'domain_devices_smartcard_alias.dart';
import 'domain_devices_smartcard_host_cert.dart';
import 'domain_devices_smartcard_passthrough.dart';
import 'domain_devices_smartcard_protocol.dart';

class const DomainDevicesSmartcard({
  /// Specifies ACPI configuration for the persistent storage device, adapting its behavior in power management scenarios.
  final pulumi.Input<DomainDevicesSmartcardAcpi?>? acpi,

  /// Specifies the memory address for the persistent storage device in the guest's address space.
  final pulumi.Input<Map<String, dynamic>?>? address,

  /// Configures the alias for the persistent storage device, allowing for easier identification within the domain.
  final pulumi.Input<DomainDevicesSmartcardAlias?>? alias,

  /// Specifies the file path to the database to be used by the smartcard.
  final pulumi.Input<String?>? database,

  /// Configures the host reference for the smartcard device.
  final pulumi.Input<bool?>? host,

  /// Defines the path to the host certificates used for the smartcard.
  final pulumi.Input<List<DomainDevicesSmartcardHostCert>?>? hostCerts,

  /// Defines the source settings for the EGD backend.
  final pulumi.Input<DomainDevicesSmartcardPassthrough?>? passthrough,

  /// Sets the protocol type for the EGD backend.
  final pulumi.Input<DomainDevicesSmartcardProtocol?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'acpi':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardAcpi,
            Map<String, dynamic>
          >(acpi, (value) => value.toMap()),
      'address': ?address,
      'alias':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardAlias,
            Map<String, dynamic>
          >(alias, (value) => value.toMap()),
      'database': ?database,
      'host': ?host,
      'hostCerts':
          ?pulumi.Input.mapOptionalInputValue<
            List<DomainDevicesSmartcardHostCert>,
            List<Map<String, dynamic>>
          >(
            hostCerts,
            (value) =>
                pulumi.Input.encodeList<
                  DomainDevicesSmartcardHostCert,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'passthrough':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardPassthrough,
            Map<String, dynamic>
          >(passthrough, (value) => value.toMap()),
      'protocol':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesSmartcardProtocol,
            Map<String, dynamic>
          >(protocol, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      acpi: pulumi.decodeOptionalObjectInput(
        map['acpi'],
        DomainDevicesSmartcardAcpi.fromMap,
      ),
      address: pulumi.decodeOptionalInput(
        map['address'],
        (value) => (value as Map).cast<String, dynamic>(),
      ),
      alias: pulumi.decodeOptionalObjectInput(
        map['alias'],
        DomainDevicesSmartcardAlias.fromMap,
      ),
      database: pulumi.decodeOptionalInput(
        map['database'],
        pulumi.decodeString,
      ),
      host: pulumi.decodeOptionalInput(map['host'], pulumi.decodeBool),
      hostCerts: pulumi.decodeOptionalInput(
        map['hostCerts'],
        (value) => pulumi.decodeObjectList(
          value,
          DomainDevicesSmartcardHostCert.fromMap,
        ),
      ),
      passthrough: pulumi.decodeOptionalObjectInput(
        map['passthrough'],
        DomainDevicesSmartcardPassthrough.fromMap,
      ),
      protocol: pulumi.decodeOptionalObjectInput(
        map['protocol'],
        DomainDevicesSmartcardProtocol.fromMap,
      ),
    );
  }
}
