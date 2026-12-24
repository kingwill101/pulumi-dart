// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_endpoint_association_subnet_mapping.dart';
import 'vpc_endpoint_association_timeouts.dart';
import 'vpc_endpoint_association_vpc_endpoint_association_status.dart';

/// Input properties used for looking up and filtering VpcEndpointAssociation resources.
class const VpcEndpointAssociationState({
  /// Description of the VPC endpoint association.
  final pulumi.Input<String?>? description,

  /// ARN that identifies the firewall.
  final pulumi.Input<String?>? firewallArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID for a subnet that's used in an association with a firewall. See `subnetMapping` Block below for details.
  final pulumi.Input<VpcEndpointAssociationSubnetMapping?>? subnetMapping,

  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,
  final pulumi.Input<VpcEndpointAssociationTimeouts?>? timeouts,

  /// ARN of the VPC Endpoint Association.
  final pulumi.Input<String?>? vpcEndpointAssociationArn,

  /// Unique identifier of the VPC endpoint association.
  final pulumi.Input<String?>? vpcEndpointAssociationId,

  /// Nested list of information about the current status of the VPC Endpoint Association.
  final pulumi.Input<List<VpcEndpointAssociationVpcEndpointAssociationStatus>?>?
  vpcEndpointAssociationStatuses,

  /// Unique identifier of the VPC for the endpoint association.
  final pulumi.Input<String?>? vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'firewallArn': ?firewallArn,
      'region': ?region,
      'subnetMapping':
          ?pulumi.Input.mapOptionalInputValue<
            VpcEndpointAssociationSubnetMapping,
            Map<String, dynamic>
          >(subnetMapping, (value) => value.toMap()),
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            VpcEndpointAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcEndpointAssociationArn': ?vpcEndpointAssociationArn,
      'vpcEndpointAssociationId': ?vpcEndpointAssociationId,
      'vpcEndpointAssociationStatuses':
          ?pulumi.Input.mapOptionalInputValue<
            List<VpcEndpointAssociationVpcEndpointAssociationStatus>,
            List<Map<String, dynamic>>
          >(
            vpcEndpointAssociationStatuses,
            (value) =>
                pulumi.Input.encodeList<
                  VpcEndpointAssociationVpcEndpointAssociationStatus,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'vpcId': ?vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      firewallArn: pulumi.decodeOptionalInput(
        map['firewallArn'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetMapping: pulumi.decodeOptionalObjectInput(
        map['subnetMapping'],
        VpcEndpointAssociationSubnetMapping.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        VpcEndpointAssociationTimeouts.fromMap,
      ),
      vpcEndpointAssociationArn: pulumi.decodeOptionalInput(
        map['vpcEndpointAssociationArn'],
        pulumi.decodeString,
      ),
      vpcEndpointAssociationId: pulumi.decodeOptionalInput(
        map['vpcEndpointAssociationId'],
        pulumi.decodeString,
      ),
      vpcEndpointAssociationStatuses: pulumi.decodeOptionalInput(
        map['vpcEndpointAssociationStatuses'],
        (value) => pulumi.decodeObjectList(
          value,
          VpcEndpointAssociationVpcEndpointAssociationStatus.fromMap,
        ),
      ),
      vpcId: pulumi.decodeOptionalInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
