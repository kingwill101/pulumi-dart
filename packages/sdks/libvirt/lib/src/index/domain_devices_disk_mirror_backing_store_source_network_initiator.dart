// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_backing_store_source_network_initiator_iqn.dart';

class const DomainDevicesDiskMirrorBackingStoreSourceNetworkInitiator({
  /// Configures the iSCSI qualified name (IQN) used for the initiator in network block device configurations.
  final pulumi.Input<
    DomainDevicesDiskMirrorBackingStoreSourceNetworkInitiatorIqn?
  >?
  iqn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iqn':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorBackingStoreSourceNetworkInitiatorIqn,
            Map<String, dynamic>
          >(iqn, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iqn: pulumi.decodeOptionalObjectInput(
        map['iqn'],
        DomainDevicesDiskMirrorBackingStoreSourceNetworkInitiatorIqn.fromMap,
      ),
    );
  }
}
