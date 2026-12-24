// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_port_group_virtual_port.dart';
import 'network_port_group_vlan.dart';

class const NetworkPortGroup({
  /// Indicates the default status of the port group.
  final pulumi.Input<String?>? default_,

  /// Sets the name for the specified port group within the network.
  final pulumi.Input<String?>? name,

  /// Controls whether to trust incoming packets based on guest-defined filters.
  final pulumi.Input<String?>? trustGuestRxFilters,

  /// Configures the virtual port associated with a port group.
  final pulumi.Input<NetworkPortGroupVirtualPort?>? virtualPort,

  /// Defines VLAN settings for the port group in the network configuration.
  final pulumi.Input<NetworkPortGroupVlan?>? vlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'default': ?default_,
      'name': ?name,
      'trustGuestRxFilters': ?trustGuestRxFilters,
      'virtualPort':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPortGroupVirtualPort,
            Map<String, dynamic>
          >(virtualPort, (value) => value.toMap()),
      'vlan':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkPortGroupVlan,
            Map<String, dynamic>
          >(vlan, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      default_: pulumi.decodeOptionalInput(map['default'], pulumi.decodeString),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      trustGuestRxFilters: pulumi.decodeOptionalInput(
        map['trustGuestRxFilters'],
        pulumi.decodeString,
      ),
      virtualPort: pulumi.decodeOptionalObjectInput(
        map['virtualPort'],
        NetworkPortGroupVirtualPort.fromMap,
      ),
      vlan: pulumi.decodeOptionalObjectInput(
        map['vlan'],
        NetworkPortGroupVlan.fromMap,
      ),
    );
  }
}
