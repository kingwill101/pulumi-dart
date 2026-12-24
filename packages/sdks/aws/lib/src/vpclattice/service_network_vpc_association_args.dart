// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'service_network_vpc_association_dns_options.dart';

/// {@template pulumi_vpclattice_service_network_vpc_association_service_network_vpc_association_args_doc}
/// The set of arguments for ServiceNetworkVpcAssociation.
/// {@endtemplate}
/// {@macro pulumi_vpclattice_service_network_vpc_association_service_network_vpc_association_args_doc}
class const ServiceNetworkVpcAssociationArgs({
  /// Configuration block for DNS option. See `dnsOptions` block below for details.
  final pulumi.Input<ServiceNetworkVpcAssociationDnsOptions?>? dnsOptions,

  /// Boolean to indicate whether to enable private DNS for the VPC association. Defaults to `false`.
  final pulumi.Input<bool?>? privateDnsEnabled,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// IDs of the security groups.
  final pulumi.Input<List<String>?>? securityGroupIds,

  /// ID or Amazon Resource Identifier (ARN) of the service network. You must use the ARN if the resources specified in the operation are in different accounts.
  required final pulumi.Input<String> serviceNetworkIdentifier,

  /// Key-value mapping of resource tags. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// ID of the VPC.
  required final pulumi.Input<String> vpcIdentifier,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dnsOptions':
          ?pulumi.Input.mapOptionalInputValue<
            ServiceNetworkVpcAssociationDnsOptions,
            Map<String, dynamic>
          >(dnsOptions, (value) => value.toMap()),
      'privateDnsEnabled': ?privateDnsEnabled,
      'region': ?region,
      'securityGroupIds': ?securityGroupIds,
      'serviceNetworkIdentifier': serviceNetworkIdentifier,
      'tags': ?tags,
      'vpcIdentifier': vpcIdentifier,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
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
      serviceNetworkIdentifier: pulumi.decodeInput(
        map['serviceNetworkIdentifier'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      vpcIdentifier: pulumi.decodeInput(
        map['vpcIdentifier'],
        pulumi.decodeString,
      ),
    );
  }
}
