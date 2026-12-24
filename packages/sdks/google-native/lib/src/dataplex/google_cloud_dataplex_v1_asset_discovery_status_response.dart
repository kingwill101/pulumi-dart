// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_cloud_dataplex_v1_asset_discovery_status_stats_response.dart';

/// Status of discovery for an asset.
class const GoogleCloudDataplexV1AssetDiscoveryStatusResponse({
  /// The duration of the last discovery run.
  required final pulumi.Input<String> lastRunDuration,

  /// The start time of the last discovery run.
  required final pulumi.Input<String> lastRunTime,

  /// Additional information about the current state.
  required final pulumi.Input<String> message,

  /// The current status of the discovery feature.
  required final pulumi.Input<String> state,

  /// Data Stats of the asset reported by discovery.
  required final pulumi.Input<
    GoogleCloudDataplexV1AssetDiscoveryStatusStatsResponse
  >
  stats,

  /// Last update time of the status.
  required final pulumi.Input<String> updateTime,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'lastRunDuration': lastRunDuration,
      'lastRunTime': lastRunTime,
      'message': message,
      'state': state,
      'stats':
          pulumi.Input.mapInputValue<
            GoogleCloudDataplexV1AssetDiscoveryStatusStatsResponse,
            Map<String, dynamic>
          >(stats, (value) => value.toMap()),
      'updateTime': updateTime,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      lastRunDuration: pulumi.decodeInput(
        map['lastRunDuration'],
        pulumi.decodeString,
      ),
      lastRunTime: pulumi.decodeInput(map['lastRunTime'], pulumi.decodeString),
      message: pulumi.decodeInput(map['message'], pulumi.decodeString),
      state: pulumi.decodeInput(map['state'], pulumi.decodeString),
      stats: pulumi.decodeObjectInput(
        map['stats'],
        GoogleCloudDataplexV1AssetDiscoveryStatusStatsResponse.fromMap,
      ),
      updateTime: pulumi.decodeInput(map['updateTime'], pulumi.decodeString),
    );
  }
}
