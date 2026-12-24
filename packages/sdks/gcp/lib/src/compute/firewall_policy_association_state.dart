// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering FirewallPolicyAssociation resources.
class const FirewallPolicyAssociationState({
  /// The target that the firewall policy is attached to.
  final pulumi.Input<String?>? attachmentTarget,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The firewall policy of the resource.
  /// This field can be updated to refer to a different Firewall Policy, which will create a new association from that new
  /// firewall policy with the flag to override the existing attachmentTarget's policy association.
  /// **Note** Due to potential risks with this operation it is *highly* recommended to use the `createBeforeDestroy` life cycle option
  /// on your exisiting firewall policy so as to prevent a situation where your attachment target has no associated policy.
  final pulumi.Input<String?>? firewallPolicy,

  /// The name for an association.
  final pulumi.Input<String?>? name,

  /// The short name of the firewall policy of the association.
  final pulumi.Input<String?>? shortName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentTarget': ?attachmentTarget,
      'deletionPolicy': ?deletionPolicy,
      'firewallPolicy': ?firewallPolicy,
      'name': ?name,
      'shortName': ?shortName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentTarget: pulumi.decodeOptionalInput(
        map['attachmentTarget'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      firewallPolicy: pulumi.decodeOptionalInput(
        map['firewallPolicy'],
        pulumi.decodeString,
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      shortName: pulumi.decodeOptionalInput(
        map['shortName'],
        pulumi.decodeString,
      ),
    );
  }
}
