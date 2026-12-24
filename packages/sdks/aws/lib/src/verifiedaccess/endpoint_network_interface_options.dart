// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'endpoint_network_interface_options_port_range.dart';

class const EndpointNetworkInterfaceOptions({
  /// ID of the network interface.
  final pulumi.Input<String?>? networkInterfaceId,

  /// IP port number.
  final pulumi.Input<int?>? port,

  /// Port ranges. See below.
  final pulumi.Input<List<EndpointNetworkInterfaceOptionsPortRange>?>?
  portRanges,

  /// IP protocol.
  final pulumi.Input<String?>? protocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'networkInterfaceId': ?networkInterfaceId,
      'port': ?port,
      'portRanges':
          ?pulumi.Input.mapOptionalInputValue<
            List<EndpointNetworkInterfaceOptionsPortRange>,
            List<Map<String, dynamic>>
          >(
            portRanges,
            (value) =>
                pulumi.Input.encodeList<
                  EndpointNetworkInterfaceOptionsPortRange,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'protocol': ?protocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      networkInterfaceId: pulumi.decodeOptionalInput(
        map['networkInterfaceId'],
        pulumi.decodeString,
      ),
      port: pulumi.decodeOptionalInput(map['port'], pulumi.decodeInt),
      portRanges: pulumi.decodeOptionalInput(
        map['portRanges'],
        (value) => pulumi.decodeObjectList(
          value,
          EndpointNetworkInterfaceOptionsPortRange.fromMap,
        ),
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
    );
  }
}
