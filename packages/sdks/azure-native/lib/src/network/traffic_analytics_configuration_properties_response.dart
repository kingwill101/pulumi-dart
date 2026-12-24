// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Parameters that define the configuration of traffic analytics.
class const TrafficAnalyticsConfigurationPropertiesResponse({
  /// Flag to enable/disable traffic analytics.
  final pulumi.Input<bool?>? enabled,

  /// The interval in minutes which would decide how frequently TA service should do flow analytics.
  final pulumi.Input<int?>? trafficAnalyticsInterval,

  /// The resource guid of the attached workspace.
  final pulumi.Input<String?>? workspaceId,

  /// The location of the attached workspace.
  final pulumi.Input<String?>? workspaceRegion,

  /// Resource Id of the attached workspace.
  final pulumi.Input<String?>? workspaceResourceId,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'enabled': ?enabled,
      'trafficAnalyticsInterval': ?trafficAnalyticsInterval,
      'workspaceId': ?workspaceId,
      'workspaceRegion': ?workspaceRegion,
      'workspaceResourceId': ?workspaceResourceId,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      enabled: pulumi.decodeOptionalInput(map['enabled'], pulumi.decodeBool),
      trafficAnalyticsInterval: pulumi.decodeOptionalInput(
        map['trafficAnalyticsInterval'],
        pulumi.decodeInt,
      ),
      workspaceId: pulumi.decodeOptionalInput(
        map['workspaceId'],
        pulumi.decodeString,
      ),
      workspaceRegion: pulumi.decodeOptionalInput(
        map['workspaceRegion'],
        pulumi.decodeString,
      ),
      workspaceResourceId: pulumi.decodeOptionalInput(
        map['workspaceResourceId'],
        pulumi.decodeString,
      ),
    );
  }
}
