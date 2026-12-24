// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_domain_interface_addresses_interface_addr.dart';

class const GetDomainInterfaceAddressesInterface({
  /// List of IP addresses assigned to this interface.
  required final pulumi.Input<List<GetDomainInterfaceAddressesInterfaceAddr>>
  addrs,

  /// MAC address of the interface.
  required final pulumi.Input<String> hwaddr,

  /// Interface name on the host (e.g., `vnet0`).
  required final pulumi.Input<String> name,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'addrs':
          pulumi.Input.mapInputValue<
            List<GetDomainInterfaceAddressesInterfaceAddr>,
            List<Map<String, dynamic>>
          >(
            addrs,
            (value) =>
                pulumi.Input.encodeList<
                  GetDomainInterfaceAddressesInterfaceAddr,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'hwaddr': hwaddr,
      'name': name,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      addrs: pulumi.decodeInput(
        map['addrs'],
        (value) => pulumi.decodeObjectList(
          value,
          GetDomainInterfaceAddressesInterfaceAddr.fromMap,
        ),
      ),
      hwaddr: pulumi.decodeInput(map['hwaddr'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
    );
  }
}
