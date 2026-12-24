// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Defines an Azure DevOps organization.
class const OrganizationResponse({
  /// Determines if the pool should have open access to all projects in this organization.
  final pulumi.Input<bool?>? openAccess,

  /// How many machines can be created at maximum in this organization out of the maximumConcurrency of the pool.
  final pulumi.Input<int?>? parallelism,

  /// Optional list of projects in which the pool should be created.
  final pulumi.Input<List<String>?>? projects,

  /// The Azure DevOps organization URL in which the pool should be created.
  required final pulumi.Input<String> url,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'openAccess': ?openAccess,
      'parallelism': ?parallelism,
      'projects': ?projects,
      'url': url,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      openAccess: pulumi.decodeOptionalInput(
        map['openAccess'],
        pulumi.decodeBool,
      ),
      parallelism: pulumi.decodeOptionalInput(
        map['parallelism'],
        pulumi.decodeInt,
      ),
      projects: pulumi.decodeOptionalInput(
        map['projects'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      url: pulumi.decodeInput(map['url'], pulumi.decodeString),
    );
  }
}
