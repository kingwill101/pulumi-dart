// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetServiceAttachmentsServiceAttachmentConnectedEndpoint({
  /// The url of the consumer network.
  required final pulumi.Input<String> consumerNetwork,

  /// The URL of the consumer forwarding rule.
  required final pulumi.Input<String> endpoint,

  /// NOTE: This field is temporarily non-functional due to an underlying API issue.
  /// Any value provided here will be ignored until the API issue is resolved, expected around 2026-03.
  /// 'The nat IPs of the connected endpoint.'
  required final pulumi.Input<List<String>> natIps,

  /// The number of consumer Network Connectivity Center spokes that the connected Private Service Connect endpoint has propagated to.
  required final pulumi.Input<int> propagatedConnectionCount,

  /// The PSC connection id of the connected endpoint.
  required final pulumi.Input<String> pscConnectionId,

  /// The status of the connection from the consumer forwarding rule to
  /// this service attachment.
  required final pulumi.Input<String> status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerNetwork': consumerNetwork,
      'endpoint': endpoint,
      'natIps': natIps,
      'propagatedConnectionCount': propagatedConnectionCount,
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
      natIps: pulumi.decodeInput(
        map['natIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      propagatedConnectionCount: pulumi.decodeInput(
        map['propagatedConnectionCount'],
        pulumi.decodeInt,
      ),
      pscConnectionId: pulumi.decodeInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
    );
  }
}
