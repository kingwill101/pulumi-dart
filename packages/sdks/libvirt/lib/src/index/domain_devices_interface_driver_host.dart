// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceDriverHost({
  /// Enables or disables checksum offloading for the host driver, optimizing how checksums are handled for network traffic on the host.
  final pulumi.Input<String?>? csum,

  /// Configures Explicit Congestion Notification (ECN) support for the host driver, influencing traffic management strategies at the host level.
  final pulumi.Input<String?>? ecn,

  /// Enables or disables Generic Segmentation Offloading (GSO) for the host driver, improving performance by offloading packet segmentation.
  final pulumi.Input<String?>? gso,

  /// Controls the usage of merged receive buffers for the host driver, optimizing how incoming packets are processed.
  final pulumi.Input<String?>? mrgRxBuf,

  /// Controls TCP Segmentation Offloading (TSO) for IPv4 in the host driver, enhancing network performance by offloading packet segmentation.
  final pulumi.Input<String?>? tso4,

  /// Controls TCP Segmentation Offloading (TSO) for IPv6 in the host driver, enhancing network performance by offloading packet segmentation.
  final pulumi.Input<String?>? tso6,

  /// Enables or disables UDP Fragmentation Offloading (UFO) for the host driver, optimizing the handling of UDP packets.
  final pulumi.Input<String?>? ufo,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'csum': ?csum,
      'ecn': ?ecn,
      'gso': ?gso,
      'mrgRxBuf': ?mrgRxBuf,
      'tso4': ?tso4,
      'tso6': ?tso6,
      'ufo': ?ufo,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      csum: pulumi.decodeOptionalInput(map['csum'], pulumi.decodeString),
      ecn: pulumi.decodeOptionalInput(map['ecn'], pulumi.decodeString),
      gso: pulumi.decodeOptionalInput(map['gso'], pulumi.decodeString),
      mrgRxBuf: pulumi.decodeOptionalInput(
        map['mrgRxBuf'],
        pulumi.decodeString,
      ),
      tso4: pulumi.decodeOptionalInput(map['tso4'], pulumi.decodeString),
      tso6: pulumi.decodeOptionalInput(map['tso6'], pulumi.decodeString),
      ufo: pulumi.decodeOptionalInput(map['ufo'], pulumi.decodeString),
    );
  }
}
