// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_network_vpc_association_dns_options.dart';

/// Input properties used for looking up and filtering ServiceNetworkVpcAssociation resources.
class const ServiceNetworkVpcAssociationState({
  /// ARN of the Association.
  final pulumi.Input<String?>? arn,

  /// Account that created the association.
  final pulumi.Input<String?>? createdBy,

  /// Configuration block for DNS option. See `dnsOptions` block below for details.
  final pulumi.Input<ServiceNetworkVpcAssociationDnsOptions?>? dnsOptions,

  /// Boolean to indicate whether to enable private DNS for the VPC association. Defaults to `false`.
  final pulumi.Input<bool?>? privateDnsEnabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IDs of the security groups.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// ID or Amazon Resource Identifier (ARN) of the service network. You must use the ARN if the resources specified in the operation are in different accounts.
  final pulumi.Input<String?>? serviceNetworkIdentifier,

  /// Operations status. Valid Values are CREATE_IN_PROGRESS | ACTIVE | DELETE_IN_PROGRESS | CREATE_FAILED | DELETE_FAILED
  final pulumi.Input<String?>? status,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// ID of the VPC.
  final pulumi.Input<String?>? vpcIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'createdBy': ?createdBy,
      'dnsOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceNetworkVpcAssociationDnsOptions,
            Map<String, dynamic>
          >(dnsOptions, (value) => value.toMap()),
      'privateDnsEnabled': ?privateDnsEnabled,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'serviceNetworkIdentifier': ?serviceNetworkIdentifier,
      'status': ?status,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'vpcIdentifier': ?vpcIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      createdBy: pulumi.decodeOptionalInput(
        map['createdBy'],
        pulumi.decodeString,
      ),
      dnsOptions: pulumi.decodeOptionalObjectInput(
        map['dnsOptions'],
        ServiceNetworkVpcAssociationDnsOptions.fromMap,
      ),
      privateDnsEnabled: pulumi.decodeOptionalInput(
        map['privateDnsEnabled'],
        pulumi.decodeBool,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      securityGroupIds: pulumi.decodeOptionalInput(
        map['securityGroupIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      serviceNetworkIdentifier: pulumi.decodeOptionalInput(
        map['serviceNetworkIdentifier'],
        pulumi.decodeString,
      ),
      status: pulumi.decodeOptionalInput(map['status'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcIdentifier: pulumi.decodeOptionalInput(
        map['vpcIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
