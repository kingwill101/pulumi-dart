// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const DistributionOriginVpcOriginConfig({
  final pulumi.Input<int?>? originKeepaliveTimeout,
  final pulumi.Input<int?>? originReadTimeout,

  /// The AWS account ID that owns the VPC origin. Required when referencing a VPC origin from a different AWS account for cross-account VPC origin access.
  final pulumi.Input<String?>? ownerAccountId,

  /// The VPC origin ID.
  required final pulumi.Input<String> vpcOriginId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'originKeepaliveTimeout': ?originKeepaliveTimeout,
      'originReadTimeout': ?originReadTimeout,
      'ownerAccountId': ?ownerAccountId,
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
      ownerAccountId: pulumi.decodeOptionalInput(
        map['ownerAccountId'],
        pulumi.decodeString,
      ),
      vpcOriginId: pulumi.decodeInput(map['vpcOriginId'], pulumi.decodeString),
    );
  }
}
