// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_organization.dart';

/// GitHub organization profile
class const GitHubOrganizationProfile({
  /// Discriminator property for OrganizationProfile.
  /// Expected value is 'GitHub'.
  required final pulumi.Input<String> kind,

  /// The list of GitHub organizations/repositories the pool should be present in.
  required final pulumi.Input<List<GitHubOrganization>> organizations,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'kind': kind,
      'organizations':
          pulumi.Input.mapInputValue<
            List<GitHubOrganization>,
            List<Map<String, dynamic>>
          >(
            organizations,
            (value) =>
                pulumi.Input.encodeList<
                  GitHubOrganization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      organizations: pulumi.decodeInput(
        map['organizations'],
        (value) => pulumi.decodeObjectList(value, GitHubOrganization.fromMap),
      ),
    );
  }
}
