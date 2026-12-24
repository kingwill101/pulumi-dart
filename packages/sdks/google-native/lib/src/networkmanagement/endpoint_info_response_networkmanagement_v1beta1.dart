// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. The specification of the endpoints for the test. EndpointInfo is derived from source and destination Endpoint and validated by the backend data plane model.
class const EndpointInfoResponseNetworkmanagementV1beta1({
  /// Destination IP address.
  required final pulumi.Input<String> destinationIp,

  /// URI of the network where this packet is sent to.
  required final pulumi.Input<String> destinationNetworkUri,

  /// Destination port. Only valid when protocol is TCP or UDP.
  required final pulumi.Input<int> destinationPort,

  /// IP protocol in string format, for example: "TCP", "UDP", "ICMP".
  required final pulumi.Input<String> protocol,

  /// URI of the source telemetry agent this packet originates from.
  required final pulumi.Input<String> sourceAgentUri,

  /// Source IP address.
  required final pulumi.Input<String> sourceIp,

  /// URI of the network where this packet originates from.
  required final pulumi.Input<String> sourceNetworkUri,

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
