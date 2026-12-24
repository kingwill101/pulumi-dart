// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// [Output Only] A connection connected to this network attachment.
class const NetworkAttachmentConnectedEndpointResponseComputeBeta({
  /// The IPv4 address assigned to the producer instance network interface. This value will be a range in case of Serverless.
  required final pulumi.Input<String> ipAddress,

  /// The IPv6 address assigned to the producer instance network interface. This is only assigned when the stack types of both the instance network interface and the consumer subnet are IPv4_IPv6.
  required final pulumi.Input<String> ipv6Address,

  /// The project id or number of the interface to which the IP was assigned.
  required final pulumi.Input<String> projectIdOrNum,

  /// Alias IP ranges from the same subnetwork.
  required final pulumi.Input<List<String>> secondaryIpCidrRanges,

  /// The status of a connected endpoint to this network attachment.
  required final pulumi.Input<String> status,

  /// The subnetwork used to assign the IP to the producer instance network interface.
  required final pulumi.Input<String> subnetwork,

  /// The CIDR range of the subnet from which the IPv4 internal IP was allocated from.
  required final pulumi.Input<String> subnetworkCidrRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ipAddress,
      'ipv6Address': ipv6Address,
      'projectIdOrNum': projectIdOrNum,
      'secondaryIpCidrRanges': secondaryIpCidrRanges,
      'status': status,
      'subnetwork': subnetwork,
      'subnetworkCidrRange': subnetworkCidrRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      ipv6Address: pulumi.decodeInput(map['ipv6Address'], pulumi.decodeString),
      projectIdOrNum: pulumi.decodeInput(
        map['projectIdOrNum'],
        pulumi.decodeString,
      ),
      secondaryIpCidrRanges: pulumi.decodeInput(
        map['secondaryIpCidrRanges'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
      subnetworkCidrRange: pulumi.decodeInput(
        map['subnetworkCidrRange'],
        pulumi.decodeString,
      ),
    );
  }
}
