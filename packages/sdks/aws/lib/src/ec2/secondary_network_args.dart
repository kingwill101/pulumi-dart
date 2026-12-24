// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'secondary_network_timeouts.dart';

/// {@template pulumi_ec2_secondary_network_secondary_network_args_doc}
/// The set of arguments for SecondaryNetwork.
/// {@endtemplate}
/// {@macro pulumi_ec2_secondary_network_secondary_network_args_doc}
class const SecondaryNetworkArgs({
  /// IPv4 CIDR block for the secondary network. The CIDR block size must be between `/12` and `/28`.
  required final pulumi.Input<String> ipv4CidrBlock,

  /// Type of secondary network. Currently only `rdma` is supported.
  required final pulumi.Input<String> networkType,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// A map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<SecondaryNetworkTimeouts?>? timeouts,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipv4CidrBlock': ipv4CidrBlock,
      'networkType': networkType,
      'region': ?region,
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            SecondaryNetworkTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipv4CidrBlock: pulumi.decodeInput(
        map['ipv4CidrBlock'],
        pulumi.decodeString,
      ),
      networkType: pulumi.decodeInput(map['networkType'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        SecondaryNetworkTimeouts.fromMap,
      ),
    );
  }
}
