// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const PrincipalAccessBoundaryPolicyDetailsRule({
  /// The description of the principal access boundary policy rule. Must be less than or equal to 256 characters.
  final pulumi.Input<String?>? description,

  /// The access relationship of principals to the resources in this rule.
  /// Possible values: ALLOW
  required final pulumi.Input<String> effect,

  /// A list of Cloud Resource Manager resources. The resource
  /// and all the descendants are included. The number of resources in a policy
  /// is limited to 500 across all rules.
  /// The following resource types are supported:
  /// * Organizations, such as `//cloudresourcemanager.googleapis.com/organizations/123`.
  /// * Folders, such as `//cloudresourcemanager.googleapis.com/folders/123`.
  /// * Projects, such as `//cloudresourcemanager.googleapis.com/projects/123`
  /// or `//cloudresourcemanager.googleapis.com/projects/my-project-id`.
  required final pulumi.Input<List<String>> resources,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'effect': effect,
      'resources': resources,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      effect: pulumi.decodeInput(map['effect'], pulumi.decodeString),
      resources: pulumi.decodeInput(
        map['resources'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
