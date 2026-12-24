// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfiguration_lication_load_balancer_subnet_association_lication_load_balancer_subnet_association_args_doc}
/// The set of arguments for LicationLoadBalancerSubnetAssociation.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_lication_load_balancer_subnet_association_lication_load_balancer_subnet_association_args_doc}
class const LicationLoadBalancerSubnetAssociationArgs({
  /// The ID of the Application Gateway for Containers. Changing this forces a new resource to be created.
  required final pulumi.Input<String> applicationLoadBalancerId,

  /// The name which should be used for this Application Gateway for Containers Association. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? name,

  /// The ID of the subnet which the Application Gateway for Containers associated to.
  ///
  /// &gt; **Note:** The subnet to be used must have a delegation for  `Microsoft.ServiceNetworking/trafficControllers` as shown in the example above.
  required final pulumi.Input<String> subnetId,

  /// A mapping of tags which should be assigned to the Application Gateway for Containers Association.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLoadBalancerId': applicationLoadBalancerId,
      'name': ?name,
      'subnetId': subnetId,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLoadBalancerId: pulumi.decodeInput(
        map['applicationLoadBalancerId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      subnetId: pulumi.decodeInput(map['subnetId'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
