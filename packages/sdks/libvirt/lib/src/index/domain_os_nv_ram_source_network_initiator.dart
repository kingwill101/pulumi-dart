// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_os_nv_ram_source_network_initiator_iqn.dart';

class const DomainOsNvRamSourceNetworkInitiator({
  /// Configures the iSCSI qualified name (IQN) used for the initiator in network block device configurations.
  final pulumi.Input<DomainOsNvRamSourceNetworkInitiatorIqn?>? iqn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iqn':
          ?pulumi.Input.mapOptionalInputValue<
            DomainOsNvRamSourceNetworkInitiatorIqn,
            Map<String, dynamic>
          >(iqn, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iqn: pulumi.decodeOptionalObjectInput(
        map['iqn'],
        DomainOsNvRamSourceNetworkInitiatorIqn.fromMap,
      ),
    );
  }
}
