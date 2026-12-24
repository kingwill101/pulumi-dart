// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyAssociationResponse({
  /// The target that the firewall policy is attached to.
  required final pulumi.Input<String> attachmentTarget,

  /// Deprecated, please use short name instead. The display name of the firewall policy of the association.
  required final pulumi.Input<String> displayName,

  /// The firewall policy ID of the association.
  required final pulumi.Input<String> firewallPolicyId,

  /// The name for an association.
  required final pulumi.Input<String> name,

  /// An integer indicating the priority of an association. The priority must be a positive value between 1 and 2147483647. Firewall Policies are evaluated from highest to lowest priority where 1 is the highest priority and 2147483647 is the lowest priority. The default value is `1000`. If two associations have the same priority then lexicographical order on association names is applied.
  required final pulumi.Input<int> priority,

  /// The short name of the firewall policy of the association.
  required final pulumi.Input<String> shortName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentTarget': attachmentTarget,
      'displayName': displayName,
      'firewallPolicyId': firewallPolicyId,
      'name': name,
      'priority': priority,
      'shortName': shortName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentTarget: pulumi.decodeInput(
        map['attachmentTarget'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      firewallPolicyId: pulumi.decodeInput(
        map['firewallPolicyId'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      priority: pulumi.decodeInput(map['priority'], pulumi.decodeInt),
      shortName: pulumi.decodeInput(map['shortName'], pulumi.decodeString),
    );
  }
}
