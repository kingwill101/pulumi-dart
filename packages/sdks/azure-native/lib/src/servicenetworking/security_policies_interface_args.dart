// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'waf_policy.dart';

/// {@template pulumi_servicenetworking_security_policies_interface_args_doc}
/// The set of arguments for SecurityPoliciesInterface.
/// {@endtemplate}
/// {@macro pulumi_servicenetworking_security_policies_interface_args_doc}
class const SecurityPoliciesInterfaceArgs({
  /// The geo-location where the resource lives
  final pulumi.Input<String?>? location,

  /// The name of the resource group. The name is case insensitive.
  required final pulumi.Input<String> resourceGroupName,

  /// SecurityPolicy
  final pulumi.Input<String?>? securityPolicyName,

  /// Resource tags.
  final pulumi.Input<Map<String, String>?>? tags,

  /// traffic controller name for path
  required final pulumi.Input<String> trafficControllerName,

  /// Web Application Firewall Policy of the Traffic Controller Security Policy. Single Security Policy can have only one policy type set.
  final pulumi.Input<WafPolicy?>? wafPolicy,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'location': ?location,
      'resourceGroupName': resourceGroupName,
      'securityPolicyName': ?securityPolicyName,
      'tags': ?tags,
      'trafficControllerName': trafficControllerName,
      'wafPolicy':
          ?pulumi.Input.mapOptionalInputValue<WafPolicy, Map<String, dynamic>>(
            wafPolicy,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      location: pulumi.decodeOptionalInput(
        map['location'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      securityPolicyName: pulumi.decodeOptionalInput(
        map['securityPolicyName'],
        pulumi.decodeString,
      ),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      trafficControllerName: pulumi.decodeInput(
        map['trafficControllerName'],
        pulumi.decodeString,
      ),
      wafPolicy: pulumi.decodeOptionalObjectInput(
        map['wafPolicy'],
        WafPolicy.fromMap,
      ),
    );
  }
}
