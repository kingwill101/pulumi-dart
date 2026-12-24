// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'git_hub_owner_response.dart';

/// Result data returned by listGitHubOwnerAvailable.
class const ListGitHubOwnerAvailableResult({
  /// Gets or sets next link to scroll over the results.
  final String? nextLink,

  /// Gets or sets list of resources.
  final List<GitHubOwnerResponse>? value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'nextLink': ?nextLink,
      'value': ?switch (value) {
        null => null,
        final guardedValue =>
          pulumi.Input.encodeList<GitHubOwnerResponse, Map<String, dynamic>>(
            guardedValue,
            (value) => value.toMap(),
          ),
      },
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      nextLink: pulumi.decodeOptional(map['nextLink'], pulumi.decodeString),
      value: pulumi.decodeOptional(
        map['value'],
        (value) => pulumi.decodeObjectList(value, GitHubOwnerResponse.fromMap),
      ),
    );
  }
}
