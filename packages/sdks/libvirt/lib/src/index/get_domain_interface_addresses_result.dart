// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_interface_addresses_interface.dart';

/// Result data returned by getDomainInterfaceAddresses.
class const GetDomainInterfaceAddressesResult({
  /// Domain UUID or name to query. Use `libvirt_domain.example.id` or `libvirt_domain.example.name` to reference a managed domain.
  final String? domain,
  final String? id,
  final List<GetDomainInterfaceAddressesInterface>? interfaces,

  /// Source to query for IP addresses:
  final String? source,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domain': ?domain,
      'id': ?id,
      'interfaces': ?switch (interfaces) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<
            GetDomainInterfaceAddressesInterface,
            Map<String, dynamic>
          >(guardedValue, (value) => value.toMap()),
      },
      'source': ?source,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domain: pulumi.decodeOptional(map['domain'], pulumi.decodeString),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      interfaces: pulumi.decodeOptional(
        map['interfaces'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainInterfaceAddressesInterface.fromMap,
        ),
      ),
      source: pulumi.decodeOptional(map['source'], pulumi.decodeString),
    );
  }
}
