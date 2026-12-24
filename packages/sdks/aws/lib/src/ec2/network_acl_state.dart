// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'network_acl_egress.dart';
import 'network_acl_ingress.dart';

/// Input properties used for looking up and filtering NetworkAcl resources.
class const NetworkAclState({
  /// ARN of the network ACL
  final pulumi.Input<String?>? arn,

  /// Egress rule. Parameters defined below. This argument is processed in attribute-as-blocks mode.
  final pulumi.Input<List<NetworkAclEgress>?>? egress,

  /// Ingress rule. Parameters defined below. This argument is processed in attribute-as-blocks mode.
  final pulumi.Input<List<NetworkAclIngress>?>? ingress,

  /// ID of the AWS account that owns the network ACL.
  final pulumi.Input<String?>? ownerId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// List of Subnet IDs to apply the ACL to.
  final pulumi.Input<List<String>?>? subnetIds,

  /// Map of tags to assign to the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of the associated VPC.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'egress':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkAclEgress>,
            List<Map<String, dynamic>>
          >(
            egress,
            (value) =>
                pulumi.Input.encodeList<NetworkAclEgress, Map<String, dynamic>>(
                  value,
                  (value) => value.toMap(),
                ),
          ),
      'ingress':
          ?pulumi.Input.mapOptionalInputValue<
            List<NetworkAclIngress>,
            List<Map<String, dynamic>>
          >(
            ingress,
            (value) =>
                pulumi.Input.encodeList<
                  NetworkAclIngress,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'ownerId': ?ownerId,
      'region': ?region,
      'subnetIds': ?subnetIds,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      egress: pulumi.decodeOptionalInput(
        map['egress'],
        (value) => pulumi.decodeObjectList(value, NetworkAclEgress.fromMap),
      ),
      ingress: pulumi.decodeOptionalInput(
        map['ingress'],
        (value) => pulumi.decodeObjectList(value, NetworkAclIngress.fromMap),
      ),
      ownerId: pulumi.decodeOptionalInput(map['ownerId'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetIds: pulumi.decodeOptionalInput(
        map['subnetIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
