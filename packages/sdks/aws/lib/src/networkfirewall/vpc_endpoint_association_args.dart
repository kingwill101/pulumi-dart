// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'vpc_endpoint_association_subnet_mapping.dart';
import 'vpc_endpoint_association_timeouts.dart';

/// {@template pulumi_networkfirewall_vpc_endpoint_association_vpc_endpoint_association_args_doc}
/// The set of arguments for VpcEndpointAssociation.
/// {@endtemplate}
/// {@macro pulumi_networkfirewall_vpc_endpoint_association_vpc_endpoint_association_args_doc}
class const VpcEndpointAssociationArgs({
  /// Description of the VPC endpoint association.
  final pulumi.Input<String?>? description,

  /// ARN that identifies the firewall.
  required final pulumi.Input<String> firewallArn,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ID for a subnet that's used in an association with a firewall. See `subnetMapping` Block below for details.
  required final pulumi.Input<VpcEndpointAssociationSubnetMapping>
  subnetMapping,

  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
  final pulumi.Input<VpcEndpointAssociationTimeouts?>? timeouts,

  /// Unique identifier of the VPC for the endpoint association.
  required final pulumi.Input<String> vpcId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'firewallArn': firewallArn,
      'region': ?region,
      'subnetMapping':
          pulumi.Input.mapInputValue<
            VpcEndpointAssociationSubnetMapping,
            Map<String, dynamic>
          >(subnetMapping, (value) => value.toMap()),
      'tags': ?tags,
      'timeouts':
          ?pulumi.Input.mapOptionalInputValue<
            VpcEndpointAssociationTimeouts,
            Map<String, dynamic>
          >(timeouts, (value) => value.toMap()),
      'vpcId': vpcId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      firewallArn: pulumi.decodeInput(map['firewallArn'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetMapping: pulumi.decodeObjectInput(
        map['subnetMapping'],
        VpcEndpointAssociationSubnetMapping.fromMap,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      timeouts: pulumi.decodeOptionalObjectInput(
        map['timeouts'],
        VpcEndpointAssociationTimeouts.fromMap,
      ),
      vpcId: pulumi.decodeInput(map['vpcId'], pulumi.decodeString),
    );
  }
}
