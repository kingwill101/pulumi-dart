// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_get_public_ipv4_pool_get_public_ipv4_pool_args_doc}
/// Arguments for getPublicIpv4Pool.
/// {@endtemplate}
/// {@macro pulumi_ec2_get_public_ipv4_pool_get_public_ipv4_pool_args_doc}
class const GetPublicIpv4PoolArgs({
  /// AWS resource IDs of a public IPv4 pool (as a string) for which this data source will fetch detailed information.
  required final pulumi.Input<String> poolId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Any tags for the address pool.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'poolId': poolId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      poolId: pulumi.decodeInput(map['poolId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
