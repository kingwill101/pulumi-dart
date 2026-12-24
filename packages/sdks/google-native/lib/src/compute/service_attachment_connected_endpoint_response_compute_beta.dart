// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Output Only] A connection connected to this service attachment.
class const ServiceAttachmentConnectedEndpointResponseComputeBeta({
  /// The url of the consumer network.
  required final pulumi.Input<String> consumerNetwork,

  /// The url of a connected endpoint.
  required final pulumi.Input<String> endpoint,

  /// The PSC connection id of the connected endpoint.
  required final pulumi.Input<String> pscConnectionId,

  /// The status of a connected endpoint to this service attachment.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerNetwork': consumerNetwork,
      'endpoint': endpoint,
      'pscConnectionId': pscConnectionId,
      'status': status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerNetwork: pulumi.decodeInput(
        map['consumerNetwork'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeInput(map['endpoint'], pulumi.decodeString),
      pscConnectionId: pulumi.decodeInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
