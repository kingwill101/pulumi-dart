// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const VpcPeeringConnectionAccepterRequester({
  /// Whether to allow a local VPC to resolve public DNS hostnames to private IP addresses when queried from instances in a peer VPC.
  final pulumi.Input<bool?>? allowRemoteVpcDnsResolution,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'allowRemoteVpcDnsResolution': ?allowRemoteVpcDnsResolution,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      allowRemoteVpcDnsResolution: pulumi.decodeOptionalInput(
        map['allowRemoteVpcDnsResolution'],
        pulumi.decodeBool,
      ),
    );
  }
}
