// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DomainDevicesInterfaceBandwidthOutbound({
  /// Sets the average outbound bandwidth limit for the interface, controlling the typical amount of outgoing traffic.
  final pulumi.Input<double?>? average,

  /// Configures the maximum burst outbound bandwidth for the interface, allowing for temporary spikes in outgoing traffic.
  final pulumi.Input<double?>? burst,

  /// Establishes the minimum outbound bandwidth guarantee for the interface, ensuring a baseline level of outgoing traffic availability.
  final pulumi.Input<double?>? floor,

  /// Sets the peak outbound bandwidth limit for the interface, defining the absolute maximum capacity for outgoing traffic.
  final pulumi.Input<double?>? peak,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'average': ?average,
      'burst': ?burst,
      'floor': ?floor,
      'peak': ?peak,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      average: pulumi.decodeOptionalInput(map['average'], pulumi.decodeNumber),
      burst: pulumi.decodeOptionalInput(map['burst'], pulumi.decodeNumber),
      floor: pulumi.decodeOptionalInput(map['floor'], pulumi.decodeNumber),
      peak: pulumi.decodeOptionalInput(map['peak'], pulumi.decodeNumber),
    );
  }
}
