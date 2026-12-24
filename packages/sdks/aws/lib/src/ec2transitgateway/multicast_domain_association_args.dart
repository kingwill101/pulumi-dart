// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_ec2transitgateway_multicast_domain_association_multicast_domain_association_args_doc}
/// The set of arguments for MulticastDomainAssociation.
/// {@endtemplate}
/// {@macro pulumi_ec2transitgateway_multicast_domain_association_multicast_domain_association_args_doc}
class const MulticastDomainAssociationArgs({
  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// The ID of the subnet to associate with the transit gateway multicast domain.
  required final pulumi.Input<String> subnetId,

  /// The ID of the transit gateway attachment.
  required final pulumi.Input<String> transitGatewayAttachmentId,

  /// The ID of the transit gateway multicast domain.
  required final pulumi.Input<String> transitGatewayMulticastDomainId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'region': ?region,
      'subnetId': subnetId,
      'transitGatewayAttachmentId': transitGatewayAttachmentId,
      'transitGatewayMulticastDomainId': transitGatewayMulticastDomainId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      transitGatewayAttachmentId: pulumi.decodeInput(
        map['transitGatewayAttachmentId'],
        pulumi.decodeString,
      ),
      transitGatewayMulticastDomainId: pulumi.decodeInput(
        map['transitGatewayMulticastDomainId'],
        pulumi.decodeString,
      ),
    );
  }
}
