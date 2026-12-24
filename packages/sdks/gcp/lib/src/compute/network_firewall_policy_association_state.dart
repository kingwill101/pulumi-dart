// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering NetworkFirewallPolicyAssociation resources.
class const NetworkFirewallPolicyAssociationState({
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
  final pulumi.Input<String?>? firewallPolicy,

  /// The name for an association.
  final pulumi.Input<String?>? name,

  /// The ID of the project in which the resource belongs.
  /// If it is not provided, the provider project is used.
  final pulumi.Input<String?>? project,

  /// The short name of the firewall policy of the association.
  final pulumi.Input<String?>? shortName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentTarget': ?attachmentTarget,
      'deletionPolicy': ?deletionPolicy,
      'firewallPolicy': ?firewallPolicy,
      'name': ?name,
      'project': ?project,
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
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      shortName: pulumi.decodeOptionalInput(
        map['shortName'],
        pulumi.decodeString,
      ),
    );
  }
}
