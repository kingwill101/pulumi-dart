// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getAnalyticsWorkspace.
class const GetAnalyticsWorkspaceResult({
  /// The workspace daily quota for ingestion in GB.
  final double? dailyQuotaGb,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,
  final String? location,
  final String? name,

  /// The Primary shared key for the Log Analytics Workspace.
  final String? primarySharedKey,
  final String? resourceGroupName,

  /// The workspace data retention in days.
  final int? retentionInDays,

  /// The Secondary shared key for the Log Analytics Workspace.
  final String? secondarySharedKey,

  /// The SKU of the Log Analytics Workspace.
  final String? sku,

  /// A mapping of tags assigned to the resource.
  final Map<String, String>? tags,

  /// The Workspace (or Customer) ID for the Log Analytics Workspace.
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dailyQuotaGb': ?dailyQuotaGb,
      'id': ?id,
      'location': ?location,
      'name': ?name,
      'primarySharedKey': ?primarySharedKey,
      'resourceGroupName': ?resourceGroupName,
      'retentionInDays': ?retentionInDays,
      'secondarySharedKey': ?secondarySharedKey,
      'sku': ?sku,
      'tags': ?tags,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dailyQuotaGb: pulumi.decodeOptional(
        map['dailyQuotaGb'],
        pulumi.decodeNumber,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      primarySharedKey: pulumi.decodeOptional(
        map['primarySharedKey'],
        pulumi.decodeString,
      ),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionInDays: pulumi.decodeOptional(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
      secondarySharedKey: pulumi.decodeOptional(
        map['secondarySharedKey'],
        pulumi.decodeString,
      ),
      sku: pulumi.decodeOptional(map['sku'], pulumi.decodeString),
      tags: pulumi.decodeOptional(
        map['tags'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      workspaceId: pulumi.decodeOptional(
        map['workspaceId'],
        pulumi.decodeString,
      ),
    );
  }
}
