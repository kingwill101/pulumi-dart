// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_devices_disk_mirror_source_network_initiator_iqn.dart';

class const DomainDevicesDiskMirrorSourceNetworkInitiator({
  /// Configures the iSCSI qualified name (IQN) used for the initiator in network block device configurations.
  final pulumi.Input<DomainDevicesDiskMirrorSourceNetworkInitiatorIqn?>? iqn,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'iqn':
          ?pulumi.Input.mapOptionalInputValue<
            DomainDevicesDiskMirrorSourceNetworkInitiatorIqn,
            Map<String, dynamic>
          >(iqn, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      iqn: pulumi.decodeOptionalObjectInput(
        map['iqn'],
        DomainDevicesDiskMirrorSourceNetworkInitiatorIqn.fromMap,
      ),
    );
  }
}
