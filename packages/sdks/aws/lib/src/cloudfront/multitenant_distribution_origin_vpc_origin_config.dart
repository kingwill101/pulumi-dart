// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const MultitenantDistributionOriginVpcOriginConfig({
  /// Custom keep-alive timeout, in seconds. By default, CloudFront uses a default timeout. Default: 5.
  final pulumi.Input<int?>? originKeepaliveTimeout,

  /// Custom read timeout, in seconds. By default, CloudFront uses a default timeout. Default: 30.
  final pulumi.Input<int?>? originReadTimeout,

  /// ID of the VPC origin that you want CloudFront to route requests to.
  required final pulumi.Input<String> vpcOriginId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'originKeepaliveTimeout': ?originKeepaliveTimeout,
      'originReadTimeout': ?originReadTimeout,
      'vpcOriginId': vpcOriginId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      originKeepaliveTimeout: pulumi.decodeOptionalInput(
        map['originKeepaliveTimeout'],
        pulumi.decodeInt,
      ),
      originReadTimeout: pulumi.decodeOptionalInput(
        map['originReadTimeout'],
        pulumi.decodeInt,
      ),
      vpcOriginId: pulumi.decodeInput(map['vpcOriginId'], pulumi.decodeString),
    );
  }
}
