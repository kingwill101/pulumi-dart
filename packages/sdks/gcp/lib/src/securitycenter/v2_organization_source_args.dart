// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_securitycenter_v2_organization_source_v2_organization_source_args_doc}
/// The set of arguments for V2OrganizationSource.
/// {@endtemplate}
/// {@macro pulumi_securitycenter_v2_organization_source_v2_organization_source_args_doc}
class const V2OrganizationSourceArgs({
  /// The description of the source (max of 1024 characters).
  final pulumi.Input<String?>? description,

  /// The source’s display name. A source’s display name must be unique
  /// amongst its siblings, for example, two sources with the same parent
  /// can't share the same display name. The display name must start and end
  /// with a letter or digit, may contain letters, digits, spaces, hyphens,
  /// and underscores, and can be no longer than 32 characters.
  required final pulumi.Input<String> displayName,

  /// The organization whose Cloud Security Command Center the Source
  /// lives in.
  required final pulumi.Input<String> organization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'description': ?description,
      'displayName': displayName,
      'organization': organization,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      description: pulumi.decodeOptionalInput(
        map['description'],
        pulumi.decodeString,
      ),
      displayName: pulumi.decodeInput(map['displayName'], pulumi.decodeString),
      organization: pulumi.decodeInput(
        map['organization'],
        pulumi.decodeString,
      ),
    );
  }
}
