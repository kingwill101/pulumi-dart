// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_encryption_configuration.dart';
import 'firewall_policy_firewall_policy.dart';

/// {@template pulumi_networkfirewall_firewall_policy_firewall_policy_args_doc}
/// The set of arguments for FirewallPolicy.
/// {@endtemplate}
/// {@macro pulumi_networkfirewall_firewall_policy_firewall_policy_args_doc}
class const FirewallPolicyArgs({
  /// Friendly description of the firewall policy.
  final pulumi.Input<String?>? description,

  /// KMS encryption configuration settings. See `encryptionConfiguration` Block below for details.
  final pulumi.Input<FirewallPolicyEncryptionConfiguration?>?
  encryptionConfiguration,

  /// Configuration block describing the rule groups and policy actions to use in the firewall policy. See `firewallPolicy` Block below for details.
  required final pulumi.Input<FirewallPolicyFirewallPolicy> firewallPolicy,

  /// Friendly name of the firewall policy.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'firewallPolicy':
          pulumi.Input.mapInputValue<
            FirewallPolicyFirewallPolicy,
            Map<String, dynamic>
          >(firewallPolicy, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        FirewallPolicyEncryptionConfiguration.fromMap,
      ),
      firewallPolicy: pulumi.decodeObjectInput(
        map['firewallPolicy'],
        FirewallPolicyFirewallPolicy.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
    );
  }
}
