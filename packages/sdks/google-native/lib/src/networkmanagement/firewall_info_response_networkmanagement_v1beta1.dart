// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// For display only. Metadata associated with a VPC firewall rule, an implied VPC firewall rule, or a hierarchical firewall policy rule.
class const FirewallInfoResponseNetworkmanagementV1beta1({
  /// Possible values: ALLOW, DENY
  required final pulumi.Input<String> action,

  /// Possible values: INGRESS, EGRESS
  required final pulumi.Input<String> direction,

  /// The display name of the VPC firewall rule. This field is not applicable to hierarchical firewall policy rules.
  required final pulumi.Input<String> displayName,

  /// The firewall rule's type.
  required final pulumi.Input<String> firewallRuleType,

  /// The URI of the VPC network that the firewall rule is associated with. This field is not applicable to hierarchical firewall policy rules.
  required final pulumi.Input<String> networkUri,

  /// The hierarchical firewall policy that this rule is associated with. This field is not applicable to VPC firewall rules.
  required final pulumi.Input<String> policy,

  /// The priority of the firewall rule.
  required final pulumi.Input<int> priority,

  /// The target service accounts specified by the firewall rule.
  required final pulumi.Input<List<String>> targetServiceAccounts,

  /// The target tags defined by the VPC firewall rule. This field is not applicable to hierarchical firewall policy rules.
  required final pulumi.Input<List<String>> targetTags,

  /// The URI of the VPC firewall rule. This field is not applicable to implied firewall rules or hierarchical firewall policy rules.
  required final pulumi.Input<String> uri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'action': action,
      'direction': direction,
      'displayName': displayName,
      'firewallRuleType': firewallRuleType,
      'networkUri': networkUri,
      'policy': policy,
      'priority': priority,
      'targetServiceAccounts': targetServiceAccounts,
      'targetTags': targetTags,
      'uri': uri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      action: pulumi.decodeInput(map['action'], pulumi.decodeString),
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      firewallRuleType: pulumi.decodeInput(
        map['firewallRuleType'],
        pulumi.decodeString,
      ),
      networkUri: pulumi.decodeInput(map['networkUri'], pulumi.decodeString),
      policy: pulumi.decodeInput(map['policy'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      targetServiceAccounts: pulumi.decodeInput(
        map['targetServiceAccounts'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      targetTags: pulumi.decodeInput(
        map['targetTags'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      uri: pulumi.decodeInput(map['uri'], pulumi.decodeString),
    );
  }
}
