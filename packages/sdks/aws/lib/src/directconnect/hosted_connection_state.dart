// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering HostedConnection resources.
class const HostedConnectionState({
  /// The Direct Connect endpoint on which the physical connection terminates.
  final pulumi.Input<String?>? awsDevice,

  /// The bandwidth of the connection. Valid values for dedicated connections: 1Gbps, 10Gbps. Valid values for hosted connections: 50Mbps, 100Mbps, 200Mbps, 300Mbps, 400Mbps, 500Mbps, 1Gbps, 2Gbps, 5Gbps, 10Gbps, and 25Gbps. Case sensitive. Refer to the AWS Direct Connection supported bandwidths for [Hosted Connections](https://docs.aws.amazon.com/directconnect/latest/UserGuide/hosted_connection.html).
  final pulumi.Input<String?>? bandwidth,

  /// The ID of the interconnect or LAG.
  final pulumi.Input<String?>? connectionId,

  /// The AWS Region where the connection is located.
  final pulumi.Input<String?>? connectionRegion,

  /// Indicates whether the connection supports a secondary BGP peer in the same address family (IPv4/IPv6).
  final pulumi.Input<String?>? hasLogicalRedundancy,

  /// Boolean value representing if jumbo frames have been enabled for this connection.
  final pulumi.Input<bool?>? jumboFrameCapable,

  /// The ID of the LAG.
  final pulumi.Input<String?>? lagId,

  /// The time of the most recent call to [DescribeLoa](https://docs.aws.amazon.com/directconnect/latest/APIReference/API_DescribeLoa.html) for this connection.
  final pulumi.Input<String?>? loaIssueTime,

  /// The location of the connection.
  final pulumi.Input<String?>? location,

  /// The name of the connection.
  final pulumi.Input<String?>? name,

  /// The ID of the AWS account of the customer for the connection.
  final pulumi.Input<String?>? ownerAccountId,

  /// The name of the AWS Direct Connect service provider associated with the connection.
  final pulumi.Input<String?>? partnerName,

  /// The name of the service provider associated with the connection.
  final pulumi.Input<String?>? providerName,

  /// (**Deprecated**) The AWS Region where the connection is located. Use `connectionRegion` instead.
  final pulumi.Input<String?>? region,

  /// The state of the connection. Possible values include: ordering, requested, pending, available, down, deleting, deleted, rejected, unknown. See [AllocateHostedConnection](https://docs.aws.amazon.com/directconnect/latest/APIReference/API_AllocateHostedConnection.html) for a description of each connection state.
  final pulumi.Input<String?>? state,

  /// The dedicated VLAN provisioned to the hosted connection.
  final pulumi.Input<int?>? vlan,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'awsDevice': ?awsDevice,
      'bandwidth': ?bandwidth,
      'connectionId': ?connectionId,
      'connectionRegion': ?connectionRegion,
      'hasLogicalRedundancy': ?hasLogicalRedundancy,
      'jumboFrameCapable': ?jumboFrameCapable,
      'lagId': ?lagId,
      'loaIssueTime': ?loaIssueTime,
      'location': ?location,
      'name': ?name,
      'ownerAccountId': ?ownerAccountId,
      'partnerName': ?partnerName,
      'providerName': ?providerName,
      'region': ?region,
      'state': ?state,
      'vlan': ?vlan,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      awsDevice: pulumi.decodeOptionalInput(
        map['awsDevice'],
        pulumi.decodeString,
      ),
      bandwidth: pulumi.decodeOptionalInput(
        map['bandwidth'],
        pulumi.decodeString,
      ),
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      connectionRegion: pulumi.decodeOptionalInput(
        map['connectionRegion'],
        pulumi.decodeString,
      ),
      hasLogicalRedundancy: pulumi.decodeOptionalInput(
        map['hasLogicalRedundancy'],
        pulumi.decodeString,
      ),
      jumboFrameCapable: pulumi.decodeOptionalInput(
        map['jumboFrameCapable'],
        pulumi.decodeBool,
      ),
      lagId: pulumi.decodeOptionalInput(map['lagId'], pulumi.decodeString),
      loaIssueTime: pulumi.decodeOptionalInput(
        map['loaIssueTime'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      partnerName: pulumi.decodeOptionalInput(
        map['partnerName'],
        pulumi.decodeString,
      ),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      vlan: pulumi.decodeOptionalInput(map['vlan'], pulumi.decodeInt),
    );
  }
}
