// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getRepositories.
class const GetRepositoriesResult({
  /// AWS Region.
  final String? id,

  /// A list if AWS Elastic Container Registries for the region.
  final List<String>? names,
  final String? region,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id, 'names': ?names, 'region': ?region};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      names: pulumi.decodeOptional(
        map['names'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
    );
  }
}
