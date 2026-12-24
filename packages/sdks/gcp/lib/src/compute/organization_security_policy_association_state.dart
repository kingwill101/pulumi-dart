// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering OrganizationSecurityPolicyAssociation resources.
class const OrganizationSecurityPolicyAssociationState({
  /// The resource that the security policy is attached to.
  final pulumi.Input<String?>? attachmentId,

  /// Whether Terraform will be prevented from destroying the resource. Defaults to DELETE.
  /// When a 'terraform destroy' or 'pulumi up' would delete the resource,
  /// the command will fail if this field is set to "PREVENT" in Terraform state.
  /// When set to "ABANDON", the command will remove the resource from Terraform
  /// management without updating or deleting the resource in the API.
  /// When set to "DELETE", deleting the resource is allowed.
  final pulumi.Input<String?>? deletionPolicy,

  /// The display name of the security policy of the association.
  final pulumi.Input<String?>? displayName,

  /// A list of folders to exclude from the security policy.
  final pulumi.Input<List<String>?>? excludedFolders,

  /// A list of projects to exclude from the security policy.
  final pulumi.Input<List<String>?>? excludedProjects,

  /// The name for an association.
  final pulumi.Input<String?>? name,

  /// The security policy ID of the association.
  final pulumi.Input<String?>? policyId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'attachmentId': ?attachmentId,
      'deletionPolicy': ?deletionPolicy,
      'displayName': ?displayName,
      'excludedFolders': ?excludedFolders,
      'excludedProjects': ?excludedProjects,
      'name': ?name,
      'policyId': ?policyId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      attachmentId: pulumi.decodeOptionalInput(
        map['attachmentId'],
        pulumi.decodeString,
      ),
      deletionPolicy: pulumi.decodeOptionalInput(
        map['deletionPolicy'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeOptionalInput(
        map['displayName'],
        pulumi.decodeString,
      ),
      excludedFolders: pulumi.decodeOptionalInput(
        map['excludedFolders'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      excludedProjects: pulumi.decodeOptionalInput(
        map['excludedProjects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      name: pulumi.decodeOptionalInput(map['name'], pulumi.decodeString),
      policyId: pulumi.decodeOptionalInput(
        map['policyId'],
        pulumi.decodeString,
      ),
    );
  }
}
