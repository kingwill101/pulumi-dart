// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkspaces.
class const GetWorkspacesResult({
  final String? aliasPrefix,

  /// List of aliases of the matched Prometheus workspaces.
  final List<String>? aliases,

  /// List of ARNs of the matched Prometheus workspaces.
  final List<String>? arns,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? region,

  /// List of workspace IDs of the matched Prometheus workspaces.
  final List<String>? workspaceIds,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliasPrefix': ?aliasPrefix,
      'aliases': ?aliases,
      'arns': ?arns,
      'id': ?id,
      'region': ?region,
      'workspaceIds': ?workspaceIds,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliasPrefix: pulumi.decodeOptional(
        map['aliasPrefix'],
        pulumi.decodeString,
      ),
      aliases: pulumi.decodeOptional(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      arns: pulumi.decodeOptional(
        map['arns'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      region: pulumi.decodeOptional(map['region'], pulumi.decodeString),
      workspaceIds: pulumi.decodeOptional(
        map['workspaceIds'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
