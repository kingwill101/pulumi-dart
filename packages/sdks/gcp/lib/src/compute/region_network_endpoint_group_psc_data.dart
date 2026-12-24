// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const RegionNetworkEndpointGroupPscData({
  /// (Output)
  /// Address allocated from given subnetwork for PSC. This IP address acts
  /// as a VIP for a PSC NEG, allowing it to act as an endpoint in L7 PSC-XLB.
  final pulumi.Input<String?>? consumerPscAddress,

  /// The PSC producer port to use when consumer PSC NEG connects to a producer. If
  /// this flag isn't specified for a PSC NEG with endpoint type
  /// private-service-connect, then PSC NEG will be connected to a first port in the
  /// available PSC producer port range.
  final pulumi.Input<String?>? producerPort,

  /// (Output)
  /// The PSC connection id of the PSC Network Endpoint Group Consumer.
  final pulumi.Input<String?>? pscConnectionId,

  /// (Output)
  /// The connection status of the PSC Network Endpoint Group Consumer.
  /// Possible values: `STATUS_UNSPECIFIED`, `PENDING`, `ACCEPTED`,
  /// `REJECTED`, `CLOSED`, `NEEDS_ATTENTION`
  final pulumi.Input<String?>? pscConnectionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerPscAddress': ?consumerPscAddress,
      'producerPort': ?producerPort,
      'pscConnectionId': ?pscConnectionId,
      'pscConnectionStatus': ?pscConnectionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerPscAddress: pulumi.decodeOptionalInput(
        map['consumerPscAddress'],
        pulumi.decodeString,
      ),
      producerPort: pulumi.decodeOptionalInput(
        map['producerPort'],
        pulumi.decodeString,
      ),
      pscConnectionId: pulumi.decodeOptionalInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
      pscConnectionStatus: pulumi.decodeOptionalInput(
        map['pscConnectionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
