// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetNetworkAttachmentConnectionEndpoint({
  /// The IPv4 address assigned to the producer instance network interface. This value will be a range in case of Serverless.
  required final pulumi.Input<String> ipAddress,

  /// The project id or number of the interface to which the IP was assigned.
  required final pulumi.Input<String> projectIdOrNum,

  /// Alias IP ranges from the same subnetwork.
  required final pulumi.Input<String> secondaryIpCidrRanges,

  /// The status of a connected endpoint to this network attachment.
  required final pulumi.Input<String> status,

  /// The subnetwork used to assign the IP to the producer instance network interface.
  required final pulumi.Input<String> subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ipAddress,
      'projectIdOrNum': projectIdOrNum,
      'secondaryIpCidrRanges': secondaryIpCidrRanges,
      'status': status,
      'subnetwork': subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeInput(map['ipAddress'], pulumi.decodeString),
      projectIdOrNum: pulumi.decodeInput(
        map['projectIdOrNum'],
        pulumi.decodeString,
      ),
      secondaryIpCidrRanges: pulumi.decodeInput(
        map['secondaryIpCidrRanges'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeInput(map['status'], pulumi.decodeString),
      subnetwork: pulumi.decodeInput(map['subnetwork'], pulumi.decodeString),
    );
  }
}
