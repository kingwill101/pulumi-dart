// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkBandwidthOutbound({
  /// Sets the average allowable rate of outbound data for the network, providing a general performance baseline.
  final pulumi.Input<double?>? average,

  /// Configures the maximum burst capacity of outbound data that can exceed the average rate temporarily.
  final pulumi.Input<double?>? burst,

  /// Specifies the minimum guaranteed rate for outbound data traffic, ensuring a baseline level of performance.
  final pulumi.Input<double?>? floor,

  /// Defines the upper limit for the peak rate of outbound data, controlling spikes in network usage.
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
