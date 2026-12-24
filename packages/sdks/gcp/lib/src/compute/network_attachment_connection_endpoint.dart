// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const NetworkAttachmentConnectionEndpoint({
  /// (Output)
  /// The IPv4 address assigned to the producer instance network interface. This value will be a range in case of Serverless.
  final pulumi.Input<String?>? ipAddress,

  /// (Output)
  /// The project id or number of the interface to which the IP was assigned.
  final pulumi.Input<String?>? projectIdOrNum,

  /// (Output)
  /// Alias IP ranges from the same subnetwork.
  final pulumi.Input<String?>? secondaryIpCidrRanges,

  /// (Output)
  /// The status of a connected endpoint to this network attachment.
  final pulumi.Input<String?>? status,

  /// (Output)
  /// The subnetwork used to assign the IP to the producer instance network interface.
  final pulumi.Input<String?>? subnetwork,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipAddress': ?ipAddress,
      'projectIdOrNum': ?projectIdOrNum,
      'secondaryIpCidrRanges': ?secondaryIpCidrRanges,
      'status': ?status,
      'subnetwork': ?subnetwork,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipAddress: pulumi.decodeOptionalInput(
        map['ipAddress'],
        pulumi.decodeString,
      ),
      projectIdOrNum: pulumi.decodeOptionalInput(
        map['projectIdOrNum'],
        pulumi.decodeString,
      ),
      secondaryIpCidrRanges: pulumi.decodeOptionalInput(
        map['secondaryIpCidrRanges'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      subnetwork: pulumi.decodeOptionalInput(
        map['subnetwork'],
        pulumi.decodeString,
      ),
    );
  }
}
