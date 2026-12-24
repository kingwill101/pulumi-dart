// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const FirewallPolicyAssociationResponseComputeBeta({
  /// The target that the firewall policy is attached to.
  required final pulumi.Input<String> attachmentTarget,

  /// Deprecated, please use short name instead. The display name of the firewall policy of the association.
  required final pulumi.Input<String> displayName,

  /// The firewall policy ID of the association.
  required final pulumi.Input<String> firewallPolicyId,

  /// The name for an association.
  required final pulumi.Input<String> name,

  /// The short name of the firewall policy of the association.
  required final pulumi.Input<String> shortName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentTarget': attachmentTarget,
      'displayName': displayName,
      'firewallPolicyId': firewallPolicyId,
      'name': name,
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
      shortName: pulumi.decodeInput(map['shortName'], pulumi.decodeString),
    );
  }
}
