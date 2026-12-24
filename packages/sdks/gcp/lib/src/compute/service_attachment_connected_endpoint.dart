// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const ServiceAttachmentConnectedEndpoint({
  /// (Output)
  /// The url of the consumer network.
  final pulumi.Input<String?>? consumerNetwork,

  /// (Output)
  /// The URL of the consumer forwarding rule.
  final pulumi.Input<String?>? endpoint,

  /// (Output)
  /// NOTE: This field is temporarily non-functional due to an underlying API issue.
  /// Any value provided here will be ignored until the API issue is resolved, expected around 2026-03.
  /// 'The nat IPs of the connected endpoint.'
  final pulumi.Input<List<String>?>? natIps,

  /// (Output)
  /// The number of consumer Network Connectivity Center spokes that the connected Private Service Connect endpoint has propagated to.
  final pulumi.Input<int?>? propagatedConnectionCount,

  /// (Output)
  /// The PSC connection id of the connected endpoint.
  final pulumi.Input<String?>? pscConnectionId,

  /// (Output)
  /// The status of the connection from the consumer forwarding rule to
  /// this service attachment.
  final pulumi.Input<String?>? status,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'consumerNetwork': ?consumerNetwork,
      'endpoint': ?endpoint,
      'natIps': ?natIps,
      'propagatedConnectionCount': ?propagatedConnectionCount,
      'pscConnectionId': ?pscConnectionId,
      'status': ?status,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      consumerNetwork: pulumi.decodeOptionalInput(
        map['consumerNetwork'],
        pulumi.decodeString,
      ),
      endpoint: pulumi.decodeOptionalInput(
        map['endpoint'],
        pulumi.decodeString,
      ),
      natIps: pulumi.decodeOptionalInput(
        map['natIps'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      propagatedConnectionCount: pulumi.decodeOptionalInput(
        map['propagatedConnectionCount'],
        pulumi.decodeInt,
      ),
      pscConnectionId: pulumi.decodeOptionalInput(
        map['pscConnectionId'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
    );
  }
}
