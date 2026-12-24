// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'activated_resource_reference.dart';
import 'resource_reference.dart';

/// {@template pulumi_cdn_tunnel_policy_args_doc}
/// The set of arguments for TunnelPolicy.
/// {@endtemplate}
/// {@macro pulumi_cdn_tunnel_policy_args_doc}
class const TunnelPolicyArgs({
  /// Domains referenced by this tunnel policy.
  required final pulumi.Input<List<ActivatedResourceReference>> domains,

  /// Name of the Azure Front Door Standard or Azure Front Door Premium which is unique within the resource group.
  required final pulumi.Input<String> profileName,

  /// Name of the Resource group within the Azure subscription.
  required final pulumi.Input<String> resourceGroupName,

  /// Target Groups referenced by this tunnel policy.
  final pulumi.Input<List<ResourceReference>?>? targetGroups,

  /// Name of the Tunnel Policy under the profile.
  final pulumi.Input<String?>? tunnelPolicyName,

  /// Protocol this tunnel will use for allowing traffic to backends.
  final pulumi.Input<dynamic>? tunnelType,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'domains':
          pulumi.Input.mapInputValue<
            List<ActivatedResourceReference>,
            List<Map<String, dynamic>>
          >(
            domains,
            (value) =>
                pulumi.Input.encodeList<
                  ActivatedResourceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'profileName': profileName,
      'resourceGroupName': resourceGroupName,
      'targetGroups':
          ?pulumi.Input.mapOptionalInputValue<
            List<ResourceReference>,
            List<Map<String, dynamic>>
          >(
            targetGroups,
            (value) =>
                pulumi.Input.encodeList<
                  ResourceReference,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'tunnelPolicyName': ?tunnelPolicyName,
      'tunnelType': ?tunnelType,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      domains: pulumi.decodeInput(
        map['domains'],
        (value) =>
            pulumi.decodeObjectList(value, ActivatedResourceReference.fromMap),
      ),
      profileName: pulumi.decodeInput(map['profileName'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeInput(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      targetGroups: pulumi.decodeOptionalInput(
        map['targetGroups'],
        (value) => pulumi.decodeObjectList(value, ResourceReference.fromMap),
      ),
      tunnelPolicyName: pulumi.decodeOptionalInput(
        map['tunnelPolicyName'],
        pulumi.decodeString,
      ),
      tunnelType: pulumi.decodeOptionalInput(
        map['tunnelType'],
        (value) => value,
      ),
    );
  }
}
