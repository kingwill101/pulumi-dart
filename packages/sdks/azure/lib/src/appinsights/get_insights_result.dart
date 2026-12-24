// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Result data returned by getInsights.
class const GetInsightsResult({
  /// The App ID associated with this Application Insights component.
  final String? appId,

  /// The type of the component.
  final String? applicationType,

  /// The connection string of the Application Insights component. (Sensitive)
  final String? connectionString,

  /// The provider-assigned unique ID for this managed resource.
  final String? id,

  /// The instrumentation key of the Application Insights component.
  final String? instrumentationKey,

  /// The Azure location where the component exists.
  final String? location,
  final String? name,
  final String? resourceGroupName,

  /// The retention period in days.
  final int? retentionInDays,

  /// Tags applied to the component.
  final Map<String, String>? tags,

  /// The id of the associated Log Analytics workspace
  final String? workspaceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'appId': ?appId,
      'applicationType': ?applicationType,
      'connectionString': ?connectionString,
      'id': ?id,
      'instrumentationKey': ?instrumentationKey,
      'location': ?location,
      'name': ?name,
      'resourceGroupName': ?resourceGroupName,
      'retentionInDays': ?retentionInDays,
      'tags': ?tags,
      'workspaceId': ?workspaceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      appId: pulumi.decodeOptional(map['appId'], pulumi.decodeString),
      applicationType: pulumi.decodeOptional(
        map['applicationType'],
        pulumi.decodeString,
      ),
      connectionString: pulumi.decodeOptional(
        map['connectionString'],
        pulumi.decodeString,
      ),
      id: pulumi.decodeOptional(map['id'], pulumi.decodeString),
      instrumentationKey: pulumi.decodeOptional(
        map['instrumentationKey'],
        pulumi.decodeString,
      ),
      location: pulumi.decodeOptional(map['location'], pulumi.decodeString),
      name: pulumi.decodeOptional(map['name'], pulumi.decodeString),
      resourceGroupName: pulumi.decodeOptional(
        map['resourceGroupName'],
        pulumi.decodeString,
      ),
      retentionInDays: pulumi.decodeOptional(
        map['retentionInDays'],
        pulumi.decodeInt,
      ),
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
