// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_directconnect_hosted_connection_hosted_connection_args_doc}
/// The set of arguments for HostedConnection.
/// {@endtemplate}
/// {@macro pulumi_directconnect_hosted_connection_hosted_connection_args_doc}
class const HostedConnectionArgs({
  /// The bandwidth of the connection. Valid values for dedicated connections: 1Gbps, 10Gbps. Valid values for hosted connections: 50Mbps, 100Mbps, 200Mbps, 300Mbps, 400Mbps, 500Mbps, 1Gbps, 2Gbps, 5Gbps, 10Gbps, and 25Gbps. Case sensitive. Refer to the AWS Direct Connection supported bandwidths for [Hosted Connections](https://docs.aws.amazon.com/directconnect/latest/UserGuide/hosted_connection.html).
  required final pulumi.Input<String> bandwidth,

  /// The ID of the interconnect or LAG.
  required final pulumi.Input<String> connectionId,

  /// The name of the connection.
  final pulumi.Input<String?>? name,

  /// The ID of the AWS account of the customer for the connection.
  required final pulumi.Input<String> ownerAccountId,

  /// The dedicated VLAN provisioned to the hosted connection.
  required final pulumi.Input<int> vlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'bandwidth': bandwidth,
      'connectionId': connectionId,
      'name': ?name,
      'ownerAccountId': ownerAccountId,
      'vlan': vlan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      bandwidth: pulumi.decodeInput(map['bandwidth'], pulumi.decodeString),
      connectionId: pulumi.decodeInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerAccountId: pulumi.decodeInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      vlan: pulumi.decodeInput(map['vlan'], pulumi.decodeInt),
    );
  }
}
