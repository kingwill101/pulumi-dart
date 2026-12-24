// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Configuration options for the private GKE cluster in a Cloud Composer environment.
class const PrivateClusterConfigComposerV1beta1({
  /// Optional. If `true`, access to the public endpoint of the GKE cluster is denied.
  final pulumi.Input<bool?>? enablePrivateEndpoint,

  /// Optional. The CIDR block from which IPv4 range for GKE master will be reserved. If left blank, the default value of '172.16.0.0/23' is used.
  final pulumi.Input<String?>? masterIpv4CidrBlock,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enablePrivateEndpoint': ?enablePrivateEndpoint,
      'masterIpv4CidrBlock': ?masterIpv4CidrBlock,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enablePrivateEndpoint: pulumi.decodeOptionalInput(
        map['enablePrivateEndpoint'],
        pulumi.decodeBool,
      ),
      masterIpv4CidrBlock: pulumi.decodeOptionalInput(
        map['masterIpv4CidrBlock'],
        pulumi.decodeString,
      ),
    );
  }
}
