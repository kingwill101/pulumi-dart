// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines a GitHub organization
class const GitHubOrganizationResponse({
  /// Optional list of repositories in which the pool should be created.
  final pulumi.Input<List<String>?>? repositories,

  /// The GitHub organization URL in which the pool should be created.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'repositories': ?repositories, 'url': url};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      repositories: pulumi.decodeOptionalInput(
        map['repositories'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
