// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetConnectivityTestRunReachabilityDetailTraceEndpointInfo({
  /// (Output)
  /// Destination IP address.
  required final pulumi.Input<String> destinationIp,

  /// (Output)
  /// URI of the network where this packet is sent to.
  required final pulumi.Input<String> destinationNetworkUri,

  /// (Output)
  /// Destination port. Only valid when protocol is TCP or UDP.
  required final pulumi.Input<int> destinationPort,

  /// (Output)
  /// IP protocol in string format, for example: "TCP", "UDP", "ICMP".
  required final pulumi.Input<String> protocol,

  /// (Output)
  /// URI of the source telemetry agent this packet originates from.
  required final pulumi.Input<String> sourceAgentUri,

  /// (Output)
  /// Source IP address.
  required final pulumi.Input<String> sourceIp,

  /// (Output)
  /// URI of the network where this packet originates from.
  required final pulumi.Input<String> sourceNetworkUri,

  /// (Output)
  /// Source port. Only valid when protocol is TCP or UDP.
  required final pulumi.Input<int> sourcePort,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationIp': destinationIp,
      'destinationNetworkUri': destinationNetworkUri,
      'destinationPort': destinationPort,
      'protocol': protocol,
      'sourceAgentUri': sourceAgentUri,
      'sourceIp': sourceIp,
      'sourceNetworkUri': sourceNetworkUri,
      'sourcePort': sourcePort,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationIp: pulumi.decodeInput(
        map['destinationIp'],
        pulumi.decodeString,
      ),
      destinationNetworkUri: pulumi.decodeInput(
        map['destinationNetworkUri'],
        pulumi.decodeString,
      ),
      destinationPort: pulumi.decodeInput(
        map['destinationPort'],
        pulumi.decodeInt,
      ),
      protocol: pulumi.decodeInput(map['protocol'], pulumi.decodeString),
      sourceAgentUri: pulumi.decodeInput(
        map['sourceAgentUri'],
        pulumi.decodeString,
      ),
      sourceIp: pulumi.decodeInput(map['sourceIp'], pulumi.decodeString),
      sourceNetworkUri: pulumi.decodeInput(
        map['sourceNetworkUri'],
        pulumi.decodeString,
      ),
      sourcePort: pulumi.decodeInput(map['sourcePort'], pulumi.decodeInt),
    );
  }
}
