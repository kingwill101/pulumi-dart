// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// All data that is specifically relevant to only network endpoint groups of type PRIVATE_SERVICE_CONNECT.
class const NetworkEndpointGroupPscDataResponseComputeBeta({
  /// Address allocated from given subnetwork for PSC. This IP address acts as a VIP for a PSC NEG, allowing it to act as an endpoint in L7 PSC-XLB.
  required final pulumi.Input<String> consumerPscAddress,

  /// The PSC connection id of the PSC Network Endpoint Group Consumer.
  required final pulumi.Input<String> pscConnectionId,

  /// The connection status of the PSC Forwarding Rule.
  required final pulumi.Input<String> pscConnectionStatus,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerPscAddress': consumerPscAddress,
      'pscConnectionId': pscConnectionId,
      'pscConnectionStatus': pscConnectionStatus,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerPscAddress: pulumi.decodeInput(
        map['consumerPscAddress'],
        pulumi.decodeString,
      ),
      pscConnectionId: pulumi.decodeInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
      pscConnectionStatus: pulumi.decodeInput(
        map['pscConnectionStatus'],
        pulumi.decodeString,
      ),
    );
  }
}
