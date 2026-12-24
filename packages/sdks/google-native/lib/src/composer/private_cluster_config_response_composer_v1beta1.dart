// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for the private GKE cluster in a Cloud Composer environment.
class const PrivateClusterConfigResponseComposerV1beta1({
  /// Optional. If `true`, access to the public endpoint of the GKE cluster is denied.
  required final pulumi.Input<bool> enablePrivateEndpoint,

  /// Optional. The CIDR block from which IPv4 range for GKE master will be reserved. If left blank, the default value of '172.16.0.0/23' is used.
  required final pulumi.Input<String> masterIpv4CidrBlock,

  /// The IP range in CIDR notation to use for the hosted master network. This range is used for assigning internal IP addresses to the cluster master or set of masters and to the internal load balancer virtual IP. This range must not overlap with any other ranges in use within the cluster's network.
  required final pulumi.Input<String> masterIpv4ReservedRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePrivateEndpoint': enablePrivateEndpoint,
      'masterIpv4CidrBlock': masterIpv4CidrBlock,
      'masterIpv4ReservedRange': masterIpv4ReservedRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePrivateEndpoint: pulumi.decodeInput(
        map['enablePrivateEndpoint'],
        pulumi.decodeBool,
      ),
      masterIpv4CidrBlock: pulumi.decodeInput(
        map['masterIpv4CidrBlock'],
        pulumi.decodeString,
      ),
      masterIpv4ReservedRange: pulumi.decodeInput(
        map['masterIpv4ReservedRange'],
        pulumi.decodeString,
      ),
    );
  }
}
