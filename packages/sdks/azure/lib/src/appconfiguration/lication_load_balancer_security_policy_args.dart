// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_appconfiguration_lication_load_balancer_security_policy_lication_load_balancer_security_policy_args_doc}
/// The set of arguments for LicationLoadBalancerSecurityPolicy.
/// {@endtemplate}
/// {@macro pulumi_appconfiguration_lication_load_balancer_security_policy_lication_load_balancer_security_policy_args_doc}
class const LicationLoadBalancerSecurityPolicyArgs({
  /// The ID of the Application Load Balancer. Changing this forces a new Application Gateway for Containers Security Policy to be created.
  required final pulumi.Input<String> applicationLoadBalancerId,

  /// The Azure Region where the Application Load Balancer Security Policy should exist. Changing this forces a new resource to be created.
  final pulumi.Input<String?>? location,

  /// The name which should be used for this Application Load Balancer Security Policy. Changing this forces a new Application Load Balancer Security Policy to be created.
  final pulumi.Input<String?>? name,

  /// A mapping of tags which should be assigned to the Application Load Balancer Security Policy.
  final pulumi.Input<Map<String, String>?>? tags,

  /// The ID of the Web Application Firewall Policy. Changing this forces a new Application Load Balancer Security Policy to be created.
  required final pulumi.Input<String> webApplicationFirewallPolicyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationLoadBalancerId': applicationLoadBalancerId,
      'location': ?location,
      'name': ?name,
      'tags': ?tags,
      'webApplicationFirewallPolicyId': webApplicationFirewallPolicyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationLoadBalancerId: pulumi.decodeInput(
        map['applicationLoadBalancerId'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      webApplicationFirewallPolicyId: pulumi.decodeInput(
        map['webApplicationFirewallPolicyId'],
        pulumi.decodeString,
      ),
    );
  }
}
