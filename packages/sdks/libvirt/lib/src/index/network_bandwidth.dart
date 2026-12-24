// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_bandwidth_inbound.dart';
import 'network_bandwidth_outbound.dart';

class const NetworkBandwidth({
  /// Sets the class identifier for the bandwidth configuration, categorizing the type of bandwidth used for the network.
  final pulumi.Input<double?>? classId,

  /// Configures the settings for outbound bandwidth, controlling the data flow sent by the network.
  final pulumi.Input<NetworkBandwidthInbound?>? inbound,

  /// Configures the settings for outbound bandwidth, controlling the data flow sent by the network.
  final pulumi.Input<NetworkBandwidthOutbound?>? outbound,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'classId': ?classId,
      'inbound':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkBandwidthInbound,
            Map<String, dynamic>
          >(inbound, (value) => value.toMap()),
      'outbound':
          ?pulumi.Input.mapOptionalInputValue<
            NetworkBandwidthOutbound,
            Map<String, dynamic>
          >(outbound, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      classId: pulumi.decodeOptionalInput(map['classId'], pulumi.decodeNumber),
      inbound: pulumi.decodeOptionalObjectInput(
        map['inbound'],
        NetworkBandwidthInbound.fromMap,
      ),
      outbound: pulumi.decodeOptionalObjectInput(
        map['outbound'],
        NetworkBandwidthOutbound.fromMap,
      ),
    );
  }
}
