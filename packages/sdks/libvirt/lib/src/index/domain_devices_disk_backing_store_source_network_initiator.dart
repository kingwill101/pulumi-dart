// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_backing_store_source_network_initiator_iqn.dart';

class const DomainDevicesDiskBackingStoreSourceNetworkInitiator({
  /// Configures the iSCSI qualified name (IQN) used for the initiator in network block device configurations.
  final pulumi.Input<DomainDevicesDiskBackingStoreSourceNetworkInitiatorIqn?>?
  iqn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iqn':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskBackingStoreSourceNetworkInitiatorIqn,
            Map<String, dynamic>
          >(iqn, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iqn: pulumi.decodeOptionalObjectInput(
        map['iqn'],
        DomainDevicesDiskBackingStoreSourceNetworkInitiatorIqn.fromMap,
      ),
    );
  }
}
