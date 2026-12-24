// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getWorkspaceTable.
class const GetWorkspaceTableResult({
  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? name,

  /// The billing plan information for the Log Analytics Workspace Table.
  final String? plan,

  /// The table's data retention in days.
  final int? retentionInDays,

  /// The table's total data retention in days.
  final int? totalRetentionInDays,
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': ?id,
      'name': ?name,
      'plan': ?plan,
      'retentionInDays': ?retentionInDays,
      'totalRetentionInDays': ?totalRetentionInDays,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      plan: pulumi.decodeOptional(map['plan'], pulumi.decodeString),
      retentionInDays: pulumi.decodeOptional(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      totalRetentionInDays: pulumi.decodeOptional(
        map['totalRetentionInDays'],
        pulumi.decodeInt,
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
