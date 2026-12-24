// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2_vpc_ipam_resource_discovery_association_vpc_ipam_resource_discovery_association_args_doc}
/// The set of arguments for VpcIpamResourceDiscoveryAssociation.
/// {@endtemplate}
/// {@macro pulumi_ec2_vpc_ipam_resource_discovery_association_vpc_ipam_resource_discovery_association_args_doc}
class const VpcIpamResourceDiscoveryAssociationArgs({
  /// ID of the IPAM to associate.
  required final pulumi.Input<String> ipamId,

  /// ID of the Resource Discovery to associate.
  required final pulumi.Input<String> ipamResourceDiscoveryId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of tags to add to the IPAM resource discovery association resource.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ipamId': ipamId,
      'ipamResourceDiscoveryId': ipamResourceDiscoveryId,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ipamId: pulumi.decodeInput(map['ipamId'], pulumi.decodeString),
      ipamResourceDiscoveryId: pulumi.decodeInput(
        map['ipamResourceDiscoveryId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
