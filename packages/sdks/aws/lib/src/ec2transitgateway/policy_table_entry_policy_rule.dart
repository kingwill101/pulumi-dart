// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'policy_table_entry_policy_rule_metadata.dart';

class const PolicyTableEntryPolicyRule({
  /// Destination CIDR block to match. If not specified, all destination CIDR blocks are matched.
  final pulumi.Input<String?>? destinationCidrBlock,

  /// Destination port or port range to match (e.g., `443` or `1024-65535`). Only valid when `protocol` is `6` (TCP) or `17` (UDP).
  final pulumi.Input<String?>? destinationPortRange,

  /// Metadata key/value tag associated with the policy rule. See below.
  final pulumi.Input<PolicyTableEntryPolicyRuleMetadata?>? metadata,

  /// Protocol number to match (e.g., `6` for TCP, `17` for UDP). If not specified, all protocols are matched.
  final pulumi.Input<String?>? protocol,

  /// Source CIDR block to match. If not specified, all source CIDR blocks are matched.
  final pulumi.Input<String?>? sourceCidrBlock,

  /// Source port or port range to match (e.g., `443` or `1024-65535`). Only valid when `protocol` is `6` (TCP) or `17` (UDP).
  final pulumi.Input<String?>? sourcePortRange,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'destinationCidrBlock': ?destinationCidrBlock,
      'destinationPortRange': ?destinationPortRange,
      'metadata':
          ?pulumi.Input.mapOptionalInputValue<
            PolicyTableEntryPolicyRuleMetadata,
            Map<String, dynamic>
          >(metadata, (value) => value.toMap()),
      'protocol': ?protocol,
      'sourceCidrBlock': ?sourceCidrBlock,
      'sourcePortRange': ?sourcePortRange,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      destinationCidrBlock: pulumi.decodeOptionalInput(
        map['destinationCidrBlock'],
        pulumi.decodeString,
      ),
      destinationPortRange: pulumi.decodeOptionalInput(
        map['destinationPortRange'],
        pulumi.decodeString,
      ),
      metadata: pulumi.decodeOptionalObjectInput(
        map['metadata'],
        PolicyTableEntryPolicyRuleMetadata.fromMap,
      ),
      protocol: pulumi.decodeOptionalInput(
        map['protocol'],
        pulumi.decodeString,
      ),
      sourceCidrBlock: pulumi.decodeOptionalInput(
        map['sourceCidrBlock'],
        pulumi.decodeString,
      ),
      sourcePortRange: pulumi.decodeOptionalInput(
        map['sourcePortRange'],
        pulumi.decodeString,
      ),
    );
  }
}
