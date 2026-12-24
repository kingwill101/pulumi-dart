// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'connection_rate_limiter_status.dart';

/// Input properties used for looking up and filtering Connection resources.
class const ConnectionState({
  /// The ARN of the connection.
  final pulumi.Input<String?>? arn,

  /// The Direct Connect endpoint on which the physical connection terminates.
  final pulumi.Input<String?>? awsDevice,

  /// The bandwidth of the connection. Valid values for dedicated connections: 1Gbps, 10Gbps, 100Gbps, and 400Gbps. Valid values for hosted connections: 50Mbps, 100Mbps, 200Mbps, 300Mbps, 400Mbps, 500Mbps, 1Gbps, 2Gbps, 5Gbps, 10Gbps, and 25Gbps. Case sensitive. Refer to the AWS Direct Connection supported bandwidths for [Dedicated Connections](https://docs.aws.amazon.com/directconnect/latest/UserGuide/dedicated_connection.html) and [Hosted Connections](https://docs.aws.amazon.com/directconnect/latest/UserGuide/hosted_connection.html).
  final pulumi.Input<String?>? bandwidth,

  /// The connection MAC Security (MACsec) encryption mode. MAC Security (MACsec) is only available on dedicated connections. Valid values are `noEncrypt`, `shouldEncrypt`, and `mustEncrypt`.
  final pulumi.Input<String?>? encryptionMode,

  /// Indicates whether the connection supports a secondary BGP peer in the same address family (IPv4/IPv6).
  final pulumi.Input<String?>? hasLogicalRedundancy,

  /// Boolean value representing if jumbo frames have been enabled for this connection.
  final pulumi.Input<bool?>? jumboFrameCapable,

  /// The AWS Direct Connect location where the connection is located. See [DescribeLocations](https://docs.aws.amazon.com/directconnect/latest/APIReference/API_DescribeLocations.html) for the list of AWS Direct Connect locations. Use `locationCode`.
  final pulumi.Input<String?>? location,

  /// Boolean value indicating whether the connection supports MAC Security (MACsec).
  final pulumi.Input<bool?>? macsecCapable,

  /// The name of the connection.
  final pulumi.Input<String?>? name,

  /// The ID of the AWS account that owns the connection.
  final pulumi.Input<String?>? ownerAccountId,

  /// The name of the AWS Direct Connect service provider associated with the connection.
  final pulumi.Input<String?>? partnerName,

  /// The MAC Security (MACsec) port link status of the connection.
  final pulumi.Input<String?>? portEncryptionStatus,

  /// The total number of inbound IPv4 route prefixes that can be allocated across the virtual interfaces on the connection.
  final pulumi.Input<int?>? prefixPoolSizeIpv4,

  /// The total number of inbound IPv6 route prefixes that can be allocated across the virtual interfaces on the connection.
  final pulumi.Input<int?>? prefixPoolSizeIpv6,

  /// The number of inbound IPv4 route prefixes in the connection prefix pool not yet allocated to a virtual interface.
  final pulumi.Input<int?>? prefixPoolUnallocatedCountIpv4,

  /// The number of inbound IPv6 route prefixes in the connection prefix pool not yet allocated to a virtual interface.
  final pulumi.Input<int?>? prefixPoolUnallocatedCountIpv6,

  /// The name of the service provider associated with the connection.
  final pulumi.Input<String?>? providerName,

  /// Rate limiter status for the connection. See `rateLimiterStatus` Block below.
  final pulumi.Input<List<ConnectionRateLimiterStatus>?>? rateLimiterStatuses,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Boolean value indicating whether you want the connection to support MAC Security (MACsec). MAC Security (MACsec) is only available on dedicated connections. See [MACsec prerequisites](https://docs.aws.amazon.com/directconnect/latest/UserGuide/direct-connect-mac-sec-getting-started.html#mac-sec-prerequisites) for more information about MAC Security (MACsec) prerequisites. Default value: `false`.
  ///
  /// &gt; **NOTE:** Changing the value of `requestMacsec` will cause the resource to be destroyed and re-created.
  final pulumi.Input<bool?>? requestMacsec,

  /// Set to true if you do not wish the connection to be deleted at destroy time, and instead just removed from the state.
  final pulumi.Input<bool?>? skipDestroy,

  /// State of the connection. See [CreateConnection](https://docs.aws.amazon.com/directconnect/latest/APIReference/API_CreateConnection.html#API_CreateConnection_ResponseSyntax) for list of possible state values.
  final pulumi.Input<String?>? state,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// A map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// The VLAN ID.
  final pulumi.Input<int?>? vlanId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'awsDevice': ?awsDevice,
      'bandwidth': ?bandwidth,
      'encryptionMode': ?encryptionMode,
      'hasLogicalRedundancy': ?hasLogicalRedundancy,
      'jumboFrameCapable': ?jumboFrameCapable,
      'location': ?location,
      'macsecCapable': ?macsecCapable,
      'name': ?name,
      'ownerAccountId': ?ownerAccountId,
      'partnerName': ?partnerName,
      'portEncryptionStatus': ?portEncryptionStatus,
      'prefixPoolSizeIpv4': ?prefixPoolSizeIpv4,
      'prefixPoolSizeIpv6': ?prefixPoolSizeIpv6,
      'prefixPoolUnallocatedCountIpv4': ?prefixPoolUnallocatedCountIpv4,
      'prefixPoolUnallocatedCountIpv6': ?prefixPoolUnallocatedCountIpv6,
      'providerName': ?providerName,
      'rateLimiterStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<ConnectionRateLimiterStatus>,
            List<Map<String, dynamic>>
          >(
            rateLimiterStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  ConnectionRateLimiterStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'region': ?region,
      'requestMacsec': ?requestMacsec,
      'skipDestroy': ?skipDestroy,
      'state': ?state,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vlanId': ?vlanId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      awsDevice: pulumi.decodeOptionalInput(
        map['awsDevice'],
        pulumi.decodeString,
      ),
      bandwidth: pulumi.decodeOptionalInput(
        map['bandwidth'],
        pulumi.decodeString,
      ),
      encryptionMode: pulumi.decodeOptionalInput(
        map['encryptionMode'],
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
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      macsecCapable: pulumi.decodeOptionalInput(
        map['macsecCapable'],
        pulumi.decodeBool,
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
      portEncryptionStatus: pulumi.decodeOptionalInput(
        map['portEncryptionStatus'],
        pulumi.decodeString,
      ),
      prefixPoolSizeIpv4: pulumi.decodeOptionalInput(
        map['prefixPoolSizeIpv4'],
        pulumi.decodeInt,
      ),
      prefixPoolSizeIpv6: pulumi.decodeOptionalInput(
        map['prefixPoolSizeIpv6'],
        pulumi.decodeInt,
      ),
      prefixPoolUnallocatedCountIpv4: pulumi.decodeOptionalInput(
        map['prefixPoolUnallocatedCountIpv4'],
        pulumi.decodeInt,
      ),
      prefixPoolUnallocatedCountIpv6: pulumi.decodeOptionalInput(
        map['prefixPoolUnallocatedCountIpv6'],
        pulumi.decodeInt,
      ),
      providerName: pulumi.decodeOptionalInput(
        map['providerName'],
        pulumi.decodeString,
      ),
      rateLimiterStatuses: pulumi.decodeOptionalInput(
        map['rateLimiterStatuses'],
        (value) =>
            pulumi.decodeObjectList(value, ConnectionRateLimiterStatus.fromMap),
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      requestMacsec: pulumi.decodeOptionalInput(
        map['requestMacsec'],
        pulumi.decodeBool,
      ),
      skipDestroy: pulumi.decodeOptionalInput(
        map['skipDestroy'],
        pulumi.decodeBool,
      ),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vlanId: pulumi.decodeOptionalInput(map['vlanId'], pulumi.decodeInt),
    );
  }
}
