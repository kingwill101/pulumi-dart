// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'firewall_policy_encryption_configuration.dart';
import 'firewall_policy_firewall_policy.dart';

/// Input properties used for looking up and filtering FirewallPolicy resources.
class const FirewallPolicyState({
  /// ARN that identifies the firewall policy.
  final pulumi.Input<String?>? arn,

  /// Friendly description of the firewall policy.
  final pulumi.Input<String?>? description,

  /// KMS encryption configuration settings. See `encryptionConfiguration` Block below for details.
  final pulumi.Input<FirewallPolicyEncryptionConfiguration?>?
  encryptionConfiguration,

  /// Configuration block describing the rule groups and policy actions to use in the firewall policy. See `firewallPolicy` Block below for details.
  final pulumi.Input<FirewallPolicyFirewallPolicy?>? firewallPolicy,

  /// Friendly name of the firewall policy.
  final pulumi.Input<String?>? name,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// Map of resource tags to associate with the resource. If configured with a provider `defaultTags` configuration block present, tags with matching keys will overwrite those defined at the provider-level.
  final pulumi.Input<Map<String, String>?>? tags,

  /// Map of tags assigned to the resource, including those inherited from the provider `defaultTags` configuration block.
  final pulumi.Input<Map<String, String>?>? tagsAll,

  /// String token used when updating a firewall policy.
  final pulumi.Input<String?>? updateToken,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'arn': ?arn,
      'description': ?description,
      'encryptionConfiguration':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyEncryptionConfiguration,
            Map<String, dynamic>
          >(encryptionConfiguration, (value) => value.toMap()),
      'firewallPolicy':
          ?pulumi.Input.mapOptionalInputValue<
            FirewallPolicyFirewallPolicy,
            Map<String, dynamic>
          >(firewallPolicy, (value) => value.toMap()),
      'name': ?name,
      'region': ?region,
      'tags': ?tags,
      'tagsAll': ?tagsAll,
      'updateToken': ?updateToken,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      arn: pulumi.decodeOptionalInput(map['arn'], pulumi.decodeString),
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      encryptionConfiguration: pulumi.decodeOptionalObjectInput(
        map['encryptionConfiguration'],
        FirewallPolicyEncryptionConfiguration.fromMap,
      ),
      firewallPolicy: pulumi.decodeOptionalObjectInput(
        map['firewallPolicy'],
        FirewallPolicyFirewallPolicy.fromMap,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      tags: pulumi.decodeOptionalInput(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      tagsAll: pulumi.decodeOptionalInput(
        map['tagsAll'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      updateToken: pulumi.decodeOptionalInput(
        map['updateToken'],
        pulumi.decodeString,
      ),
    );
  }
}
